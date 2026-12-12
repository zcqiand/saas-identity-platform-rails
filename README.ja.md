# SaaS マルチテナント・マルチアプリ ID プラットフォーム Rails バックエンド

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

SaaS マルチテナント・マルチアプリ ID プラットフォームの Rails バックエンド（`saas-identity-platform-rails`）——システム位置づけの一文（未定）。

本リポジトリは『（書籍情報未定）』のケーススタディ（未定）の実行可能な付属プロジェクトであり、書籍コードブロックの **source of truth** です。

## クイックスタート

```bash
# 前提: ruby + bundler
bundle install                       # 依存関係のインストール（Gemfile.lock でピン留め）
bundle exec rubocop --only Layout    # L1 フォーマット
bundle exec rubocop                  # L2 静的解析（別途 brakeman のセキュリティゲートあり）
bundle exec rake test                # L4 テスト
bundle exec rails server             # ローカルサーバー起動（.env SERVER_PORT=5106）
```

## 機能特性

コア機能を機能ごとに箇条書きで記述します（`docs/functions/function-tree.md` 参照）。

## 技術スタック

| 技術 | バージョン |
| :--- | :--- |
| Ruby / Rails | バージョン一覧は version-lock.json 参照（pg / puma / jwt-gem 等） |

> 依存バージョンは `version-lock.json` の `version_lock` と一致させ、lock 外のライブラリは導入しません。

## 関連書籍と章マッピング

| 章 | 主題 | 対応ソースファイル |
| :--- | :--- | :--- |
| （未定） | | |

### 書一『Ruby 基礎から実プロジェクトまで』（第二部）

- 書籍の位置づけ: xr-know-012。第33・34・35・36・37・38・39・40・41章の本文コードブロックは本リポジトリの `source=` アンカーに紐付け
- 対応バージョン: `v0.1.5-20261004`（registry 凍結タグ。コードはこれを基準とします）

| 章 | 章題 | 対応ソースファイル |
| :--- | :--- | :--- |
| 33 | プロジェクト2開始: モノリスからプラットフォームへ——SaaS マルチテナント概観とテナントリソース | `app/controllers/admin_tenants_controller.rb` |
| 34 | メンバーと招待: テナントに属する人々 | `app/controllers/tenant_members_controller.rb` |
| 35 | パスワードログインとセッションセキュリティ | `app/controllers/sessions_controller.rb` + `app/services/auth/login_service.rb` |
| 36 | RBAC 権限モデル: ロール・割り当て・認可マトリクス | `app/controllers/tenant_members_controller.rb` + `app/controllers/tenant_role_menus_controller.rb` + `app/controllers/tenant_roles_controller.rb` |
| 37 | テナントコンテキストとアプリ契約 | `app/controllers/me_controller.rb` + `app/controllers/tenant_applications_controller.rb` |
| 38 | メニューツリーと実効認可 | `app/controllers/client_menus_controller.rb` + `app/services/me/menu_tree.rb` |
| 39 | OAuth 2.0（前編）: アプリ登録と認可コード発行 | `app/controllers/admin_clients_controller.rb` + `app/controllers/clients_controller.rb` + `app/services/oauth/authorize_service.rb` |
| 40 | OAuth 2.0（後編）: トークン交換とリフレッシュ | `app/services/oauth/token_service.rb` |
| 41 | プロジェクト2完了: 双プロジェクトの総まとめとステップアップロードマップ | `app/services/me/menu_tree.rb` |
## クイックリンク

- [CLAUDE.md](CLAUDE.md) — 開発規約とコーディング規範
- [システムアーキテクチャ](docs/ARCHITECTURE.md) — 構造 / 境界 / データフロー / 意思決定
- [機能仕様](docs/functions/function-tree.md) — 機能名・説明・受け入れ基準
- [今後の開発計画](PLAN.md) — TODO と反復の方向性
- [更新履歴](CHANGELOG.md) — バージョン変更履歴
