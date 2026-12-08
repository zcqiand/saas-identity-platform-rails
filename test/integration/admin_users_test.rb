# frozen_string_literal: true

require_relative '../test_helper'
require_relative 'support'

# admin-users 面（M01.F05.I01 listSysUsers，2026-11-05 人裁 shared 新 op）集成测试。
# 本次随 2026-12-08 人裁①③批 gen-shared 重放补齐（rails manifest 曾停旧 commit 漏同步，
# RouteParityTest 钉出）。语义锚 nextjs 正源（route.ts）：平台级模糊搜索 username/email
# contains 大小写不敏感；分页 0 基 Page<SysUser>；排序 created_at DESC；
# sys_user.status 视图映射 1=active / 2=invited / 其余=disabled（家族四值 ADR-0032）；
# 契约 SysUser 无 password 字段——响应不得泄漏凭据。
class AdminUsersTest < ActionDispatch::IntegrationTest
  include IntegrationSupport

  PREFIX = 'tf-au'

  def setup
    @token = login['accessToken']
  end

  def teardown
    SysUser.where('username LIKE ?', "#{PREFIX}-%").delete_all
  end

  test 'missing bearer is 401' do
    get '/api/v1/admin/users'
    assert_equal 401, response.status
  end

  test 'query fuzzy-matches username and email case-insensitively' do
    uniq = SecureRandom.hex(4)
    create_user("#{PREFIX}-qm-#{uniq}", email: "Mix#{uniq}@Example.COM")

    # username contains（大小写不敏感）
    get "/api/v1/admin/users?query=#{PREFIX}-QM-#{uniq.upcase}", headers: auth_header(@token)
    assert_equal 200, response.status
    usernames = body_items.map { |u| u['username'] }
    assert_includes usernames, "#{PREFIX}-qm-#{uniq}"

    # email contains（大小写不敏感）
    get "/api/v1/admin/users?query=mix#{uniq}@example", headers: auth_header(@token)
    assert_equal 200, response.status
    usernames = body_items.map { |u| u['username'] }
    assert_includes usernames, "#{PREFIX}-qm-#{uniq}"

    # 不匹配的 query 不该带出
    get "/api/v1/admin/users?query=nomatch-#{uniq}", headers: auth_header(@token)
    assert_empty(body_items.select { |u| u['username'] == "#{PREFIX}-qm-#{uniq}" })
  end

  test 'pagination is zero-based with total over filtered scope' do
    uniq = SecureRandom.hex(4)
    t = Time.now.change(usec: 0)
    3.times do |i|
      create_user("#{PREFIX}-pg-#{uniq}-#{i}",
                  created_at: t - ((100 - i) * 60), updated_at: t - ((100 - i) * 60))
    end

    # 0 基：page=0 取第 1 页（created_at DESC => 最新在前）
    get "/api/v1/admin/users?query=#{PREFIX}-pg-#{uniq}&page=0&pageSize=2",
        headers: auth_header(@token)
    assert_equal 200, response.status
    b = JSON.parse(response.body)
    assert_equal 3, b['total']
    assert_equal 0, b['page']
    assert_equal 2, b['pageSize']
    assert_equal(["#{PREFIX}-pg-#{uniq}-2", "#{PREFIX}-pg-#{uniq}-1"],
                 b['items'].map { |u| u['username'] })

    # page=1 翻页
    get "/api/v1/admin/users?query=#{PREFIX}-pg-#{uniq}&page=1&pageSize=2",
        headers: auth_header(@token)
    b = JSON.parse(response.body)
    assert_equal(["#{PREFIX}-pg-#{uniq}-0"], b['items'].map { |u| u['username'] })
  end

  test 'status maps 1=active 2=invited 0=disabled and password never leaks' do
    uniq = SecureRandom.hex(4)
    create_user("#{PREFIX}-st-#{uniq}-a", status: 1)
    create_user("#{PREFIX}-st-#{uniq}-i", status: 2)
    create_user("#{PREFIX}-st-#{uniq}-d", status: 0)

    get "/api/v1/admin/users?query=#{PREFIX}-st-#{uniq}", headers: auth_header(@token)
    assert_equal 200, response.status
    by_name = body_items.to_h { |u| [u['username'], u] }
    assert_equal 'active', by_name["#{PREFIX}-st-#{uniq}-a"]['status']
    assert_equal 'invited', by_name["#{PREFIX}-st-#{uniq}-i"]['status']
    assert_equal 'disabled', by_name["#{PREFIX}-st-#{uniq}-d"]['status']
    body_items.each { |u| assert_not u.key?('password'), '契约 SysUser 无 password 字段' }
  end

  private

  def create_user(username, email: nil, status: 1, created_at: nil, updated_at: nil)
    SysUser.create!(username: username, password: "plain:x-#{username}",
                    email: email, status: status,
                    created_at: created_at, updated_at: updated_at || created_at)
  end

  def body_items
    JSON.parse(response.body)['items']
  end
end
