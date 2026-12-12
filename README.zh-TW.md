# SaaS 多租戶多應用身份平臺 Rails 後端

[English](README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

SaaS 多租戶多應用身份平臺 Rails 後端（`saas-identity-platform-rails`）——一句話系統定位（待補）。

本倉為《（書稿資訊待補）》案例（待補）的可執行配套工程，是書稿程式碼塊的 **source of truth**。

## 快速開始

```bash
# 前置：ruby + bundler
bundle install                       # 安装依赖（Gemfile.lock 钉版）
bundle exec rubocop --only Layout    # L1 格式
bundle exec rubocop                  # L2 静态（另有 brakeman 安全门）
bundle exec rake test                # L4 测试
bundle exec rails server             # 本地起服务（.env SERVER_PORT=5106）
```

## 功能特性

按特性分點描述核心功能（見 `docs/functions/function-tree.md`）。

## 技術棧

| 技術 | 版本 |
| :--- | :--- |
| Ruby / Rails | 版本全集見 version-lock.json（pg / puma / jwt-gem…） |

> 依賴版本與 `version-lock.json` 的 `version_lock` 一致，不引入 lock 外的庫。

## 配套書籍及章節對映

| 章 | 主題 | 對應原始檔 |
| :--- | :--- | :--- |
| （待補） | | |

### 書一《Ruby從入門到專案實踐》（第二部分）

- 書稿定位：xr-know-012，第 33、34、35、36、37、38、39、40、41 章正文程式碼塊掛本倉 `source=` 錨點
- 配套版本：`v0.1.5-20261004`（registry 凍結 tag，程式碼以此為準）

| 章 | 章題 | 對應原始檔 |
| :--- | :--- | :--- |
| 33 | 專案二啟動：從單體到平臺——SaaS 多租戶導覽與租戶資源 | `app/controllers/admin_tenants_controller.rb` |
| 34 | 成員與邀請：租戶裡的人 | `app/controllers/tenant_members_controller.rb` |
| 35 | 密碼登入與會話安全 | `app/controllers/sessions_controller.rb` + `app/services/auth/login_service.rb` |
| 36 | RBAC 許可權模型：角色、分配與授權矩陣 | `app/controllers/tenant_members_controller.rb` + `app/controllers/tenant_role_menus_controller.rb` + `app/controllers/tenant_roles_controller.rb` |
| 37 | 租戶上下文與應用訂閱 | `app/controllers/me_controller.rb` + `app/controllers/tenant_applications_controller.rb` |
| 38 | 選單樹與有效授權 | `app/controllers/client_menus_controller.rb` + `app/services/me/menu_tree.rb` |
| 39 | OAuth 2.0（上）：應用註冊與授權碼簽發 | `app/controllers/admin_clients_controller.rb` + `app/controllers/clients_controller.rb` + `app/services/oauth/authorize_service.rb` |
| 40 | OAuth 2.0（下）：令牌交換與重新整理 | `app/services/oauth/token_service.rb` |
| 41 | 專案二完成：雙專案收官與進階路線圖 | `app/services/me/menu_tree.rb` |
## 快速連結

- [CLAUDE.md](CLAUDE.md) — 開發約定與編碼規範
- [系統架構.md](docs/ARCHITECTURE.md) — 結構 / 邊界 / 資料流 / 決策
- [功能規格.md](docs/functions/function-tree.md) — 功能名稱、描述與驗收標準
- [未來開發計劃](PLAN.md) — 待辦與迭代方向
- [更新日誌](CHANGELOG.md) — 版本變更記錄
