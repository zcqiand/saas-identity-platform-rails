# 更新日志

格式照 `v<MAJOR>.<MINOR>.<PATCH>-<YYYYMMDD>`（tag 即放行：全量回归绿后打 tag）。

## [Unreleased]

- ci(contract-baseline): **contract-baseline job 接线——本仓 vs nextjs 基准比对双闸
  （REQ-2026-046，2026-12-15 人裁）**——job 形状照 saas-fastapi 正典镜像（ephemeral PG
  saas_p2_test + sibling clone shared/nextjs/contract-test + shared migrate/seed +
  nextjs :5101 + 本仓 :5106 双起服 + CT 全量 `CONTRACT_TARGETS=nextjs,rails`）；
  deploy.needs 扩双闸 `[test, contract-baseline]`；本仓起服=Dockerfile CMD 同款
  puma（RAILS_ENV=production + SECRET_KEY_BASE 必填）；本地盘点 214/214 全绿
  （2026-12-17 Task 14）。
- refactor(contract 回放 2026-12-08 人裁①③批)：**invitations 退役 + oauth authorize
  scope 必填**，shared 0aa9bf7（Phase A）回放本仓。
  ①shared op `POST /tenants/{tenantId}/members/invitations`（M00.F02.I06）移除
  （nextjs 缺失 405 阻塞 flutter，人裁按退役处理）——`config/routes.rb` 删
  invitations 路由（退役注记在案）；`tenant_members_controller.rb` 删
  invite_tenant_user action；`Family::MemberViews` 删 nested_view/member_part/
  user_part（I42 嵌套 view 仅 invitations 消费）；`Family::Dicts` 删 user_status
  （唯一消费面随退）。②shared `AuthorizeCodeRequest.scope` optional→required
  （`@minLength(1)`）——`OAuth::AuthorizeService` responseType 校验后补
  `scope.blank? → ArgumentError('INVALID_REQUEST: scope required')` → 400，缺/空
  scope 不再落 code 行。TDD：oauth_flow_test 2 例先红（200→期望 400 取证），修复
  后绿；合法流 authorize_params 补 `scope: 'lab.read lab.write'`。随批生成面回放：
  `scripts/gen-shared.sh` 重跑——`lib/generated/api_manifest.json` 删
  TenantMembers_inviteTenantUser（47 ops）、`public/api-docs/openapi.json` 同步、
  last-gen-shared marker 刷至 shared 0aa9bf7；OauthTokenRaceTest authorize_params
  补 scope（缺 scope 曾使 authorize 200→400 连带红，人裁③语义下为预期）。
  **随批补齐漏同步 op**：manifest 重放拉进 `AdminUsers_listSysUsers`
  （M01.F05.I01，2026-11-05 人裁 shared 新 op，本仓 gen-shared 曾停旧 commit 从未
  回放，RouteParityTest 钉出）——`admin_users_controller.rb` 新建（平台级不
  tenant-scoped；query ILIKE 模糊 username/email、0 基分页、created_at DESC、
  `Family::Dicts.user_status` 复挂 1=active/2=invited/其余=disabled、DTO 无
  password 字段），routes.rb 补 `GET /admin/users`；TDD：admin_users_test.rb
  4 例先红（route 缺失 404 取证 13:50），实现后绿。
  兄弟仓同步清单
  （同批回放）：shared（主批）/ nextjs（零改动）/ aspnetcore / springboot /
  laravel / fastapi / kotlin / contract-test / flutter（codegen + 邀请 UI 移除）；
  go / django 探明零改动。

- chore(cors): SAAS_CORS_ALLOWED_ORIGINS 白名单补 saas-angular prod origin（2026-12-07，
  angular 进切换器七栈注册表前置件，lab-nextjs 30cdb3d / lab-rules 3cf4a3e 同款形状）。
  saas-angular SPA prod 浏览器可切换直连本后端（切换器 knownBackendsFor prod 域名表）。
  deploy 脚本三处（bootstrap printf / append_if_missing / origin 级 reconcile loop）补 https://saas-angular.xiangru.uk；.env.example dev 表补
  http://localhost:5112（angular dev server）。零代码面改动。兄弟仓同步清单：
  saas-aspnetcore（鉴权根修批同批落）、saas-nextjs（已含 saas-angular reconcile）、
  saas-laravel（ACAO=* 天然放行）、saas-angular（注册表扩容批本批）。
- fix(tenant): 读侧两态转正 1=active/0=suspended——恒 active quirk 退役（2026-12-05 人裁，
  全家族 tenant status 两态收敛批；plan `2026-12-05-tenant-status-two-state.md` Task 6）。
  `admin_tenants_controller.rb` tenant_dto 改 `status==1 ? 'active' : 'suspended'`，
  「springboot toDto 忠实镜像（已知 quirk 勿修）」注记清除改注两态正典；写侧 active->1
  其余->0 不动。测试面新增 `test/integration/admin_tenants_test.rb` 两例（1 读 active /
  0 读 suspended + PATCH suspended 落 0 读回 suspended），TDD 红先（2 失败取证 19:51）。
  兄弟仓同步清单：nextjs / aspnetcore / django / springboot / fastapi / shared（同批各自转正），
  laravel 同 commit 同形状。

历史版本（tag 底账，明细见 git log）：

- 未发版（2026-11-25）— chore(env): .env.test 头注释陈旧修正——「与 springboot .env.test
  值 saas_dev 有意不同」已失效（springboot 防复发② 2026-11-25 同批改指 saas_test，
  两栈不再分叉）；注释级改动，行为零影响。兄弟仓同步清单：无。

- `v0.1.7-20261007`（2026-10-07）— chore(env): CORS dev 白名单追加 saas-flutter 5108（REQ-2026-002 Phase 2 T4）
- `v0.1.6-20261004`（2026-10-04）— docs(handoff): 收录 code-suite-handoff v1 写书事实底
- `v0.1.5-20261004`（2026-10-04）— chore(license): 补 MIT LICENSE —— xr-know-012 case-import 前置（LICENSE-only 一笔）
- `v0.1.4-20261003`（2026-10-03）— docs(anchor): xr-know-012 案例注锚——48 fn-ID 落位 14 文件 +48 行纯注释（gate 全绿）
- `v0.1.3-20261002`（2026-10-02）— docs(req): saas-rails REQ-2026-001 T-3 证据换用末版代码后实测判定
- `v0.1.2-20261002`（2026-10-02）— docs(req): REQ-2026-001 根路径跳转 Swagger 对齐文档——功能影响 0（基础设施端点不进树，待评审）
- `v0.1.1-20260929`（2026-09-29）— fix(config): prod 关 force_ssl（TLS 由 nginx 终结）
- `v0.1.0-20260929`（2026-09-29）— fix(ci): bin/* shebang 去 Windows 化（ruby.exe → ruby）+ eager-load 走 bundle exec
