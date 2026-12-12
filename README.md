# SaaS Multi-Tenant Multi-App Identity Platform — Rails Backend

English | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

The Rails backend of the SaaS Multi-Tenant Multi-App Identity Platform (`saas-identity-platform-rails`) — one-line system positioning (TBD).

This repository is the runnable companion project for the case study (TBD) of "(book info TBD)" and serves as the **source of truth** for the book's code blocks.

## Quick Start

```bash
# Prerequisites: ruby + bundler
bundle install                       # Install dependencies (pinned by Gemfile.lock)
bundle exec rubocop --only Layout    # L1 formatting
bundle exec rubocop                  # L2 static analysis (plus a brakeman security gate)
bundle exec rake test                # L4 tests
bundle exec rails server             # Start local server (.env SERVER_PORT=5106)
```

## Features

Core features are described point by point by feature (see `docs/functions/function-tree.md`).

## Tech Stack

| Technology | Version |
| :--- | :--- |
| Ruby / Rails | Full version set in version-lock.json (pg / puma / jwt-gem…) |

> Dependency versions match the `version_lock` in `version-lock.json`; no libraries outside the lock are introduced.

## Companion Books and Chapter Mapping

| Chapter | Topic | Source Files |
| :--- | :--- | :--- |
| (TBD) | | |

### Book 1: "Ruby: From Basics to Real-World Projects" (Part II)

- Book positioning: xr-know-012; code blocks in Chapters 33, 34, 35, 36, 37, 38, 39, 40, 41 carry `source=` anchors to this repo
- Companion version: `v0.1.5-20261004` (registry-frozen tag; code follows it as the baseline)

| Chapter | Chapter Title | Source Files |
| :--- | :--- | :--- |
| 33 | Project 2 kickoff: from monolith to platform — a tour of SaaS multi-tenancy and tenant resources | `app/controllers/admin_tenants_controller.rb` |
| 34 | Members and invitations: the people in a tenant | `app/controllers/tenant_members_controller.rb` |
| 35 | Password login and session security | `app/controllers/sessions_controller.rb` + `app/services/auth/login_service.rb` |
| 36 | RBAC permission model: roles, assignments, and the authorization matrix | `app/controllers/tenant_members_controller.rb` + `app/controllers/tenant_role_menus_controller.rb` + `app/controllers/tenant_roles_controller.rb` |
| 37 | Tenant context and app subscriptions | `app/controllers/me_controller.rb` + `app/controllers/tenant_applications_controller.rb` |
| 38 | Menu tree and effective authorization | `app/controllers/client_menus_controller.rb` + `app/services/me/menu_tree.rb` |
| 39 | OAuth 2.0 (Part 1): app registration and authorization code issuance | `app/controllers/admin_clients_controller.rb` + `app/controllers/clients_controller.rb` + `app/services/oauth/authorize_service.rb` |
| 40 | OAuth 2.0 (Part 2): token exchange and refresh | `app/services/oauth/token_service.rb` |
| 41 | Project 2 complete: wrapping up both projects and the roadmap ahead | `app/services/me/menu_tree.rb` |
## Quick Links

- [CLAUDE.md](CLAUDE.md) — Development conventions and coding standards
- [Architecture](docs/ARCHITECTURE.md) — Structure / Boundaries / Data Flow / Decisions
- [Function Spec](docs/functions/function-tree.md) — Feature names, descriptions, and acceptance criteria
- [Future Development Plan](PLAN.md) — TODOs and iteration roadmap
- [Changelog](CHANGELOG.md) — Version change history
