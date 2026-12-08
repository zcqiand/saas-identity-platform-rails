# frozen_string_literal: true

# tag: admin-users —— JWT 必需、平台级（不 tenant-scoped）。
# M01.F05.I01 listSysUsers（2026-11-05 人裁 shared 新 op；rails manifest 曾停旧 commit
# 漏同步，2026-12-08 人裁①③批 gen-shared 重放时 RouteParityTest 钉出补齐）。
# 语义锚 nextjs 正源（route.ts）：query contains 匹配 username/email（ILIKE 大小写
# 不敏感）、缺省列全量；分页 0 基 Page<SysUser>；排序 created_at DESC；
# 契约 SysUser 无 password 字段——DTO 不带凭据。
class AdminUsersController < ApplicationController
  include TenantGuard

  # @impl M01.F05.I01
  def list_sys_users
    scope = SysUser.all
    query = params[:query].to_s.strip
    if query.present?
      pat = "%#{ActiveRecord::Base.sanitize_sql_like(query)}%"
      scope = scope.where('username ILIKE ? OR email ILIKE ?', pat, pat)
    end
    render_paginated(scope.order(created_at: :desc)) { |u| user_dto(u) }
  end

  private

  def user_dto(u)
    {
      id: u.id,
      username: u.username,
      email: u.email,
      mobile: u.mobile,
      status: Family::Dicts.user_status(u.status),
      created_at: u.created_at,
      updated_at: u.updated_at
    }
  end
end
