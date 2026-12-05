# frozen_string_literal: true

require_relative '../test_helper'
require_relative 'support'

# admin-tenants 面集成测试（真库）：tenant status 读侧两态转正。
# 2026-12-05 人裁批：全家族统一 smallint 1=active / 0=suspended，
# 「读侧恒 'active'」quirk 退役——DB 0 行读回必须 'suspended'。
class AdminTenantsTest < ActionDispatch::IntegrationTest
  include IntegrationSupport

  def setup
    @token = login['accessToken']
  end

  test 'tenant dto reads smallint 1 as active and 0 as suspended' do
    key = "tf-at-two-state-#{SecureRandom.hex(4)}"
    tenant = Tenant.create!(tenant_key: key, name: 'TF Two State', status: 1)

    get "/api/v1/admin/tenants/#{tenant.id}", headers: auth_header(@token)
    assert_equal 200, response.status
    assert_equal 'active', JSON.parse(response.body)['status']

    # 两态正典：读侧 status==1 ? 'active' : 'suspended'（DB 0 行不得再读 'active'）
    tenant.update!(status: 0)
    get "/api/v1/admin/tenants/#{tenant.id}", headers: auth_header(@token)
    assert_equal 200, response.status
    assert_equal 'suspended', JSON.parse(response.body)['status']
  end

  test 'update tenant suspended writes 0 and reads back suspended' do
    key = "tf-at-suspend-#{SecureRandom.hex(4)}"
    tenant = Tenant.create!(tenant_key: key, name: 'TF Suspend', status: 1)

    patch "/api/v1/admin/tenants/#{tenant.id}",
          params: { status: 'suspended' }, headers: auth_header(@token), as: :json
    assert_equal 200, response.status
    assert_equal 0, tenant.reload.status
    assert_equal 'suspended', JSON.parse(response.body)['status']
  end
end
