# 更新日志

格式照 `v<MAJOR>.<MINOR>.<PATCH>-<YYYYMMDD>`（tag 即放行：全量回归绿后打 tag）。

## [Unreleased]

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
