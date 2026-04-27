# Contributing Guide

## Branch Strategy

| Branch | Purpose |
|--------|---------|
| `main` | Stable, demo-ready code only |
| `develop` | Integration — merge your feature branches here |
| `feature/database-module` | Student 1: DB, models, utils |
| `feature/admin-module` | Student 2: Admin GUI panels |
| `feature/customer-module` | Student 3: Customer GUI panels |
| `feature/ai-reports` | Student 4: AI engine + Reports |

## Workflow

```bash
# 1. Always start from develop
git checkout develop
git pull origin develop

# 2. Create your feature branch
git checkout -b feature/your-module

# 3. Make changes, commit often with clear messages
git add src/main/java/gui/CustomerBillsPanel.java
git commit -m "feat(customer): add Pay Now button to bills panel"

# 4. Push and open a Pull Request to develop
git push origin feature/your-module
```

## Commit Message Format

```
type(scope): short description

Types: feat | fix | refactor | docs | style | chore
Scope: admin | customer | database | ai | ui | build

Examples:
  feat(admin): add meter management export to Excel
  fix(database): handle null meter_number in customer query
  docs(readme): update setup instructions
```

## Rules

1. **Never commit `config/db.properties`** — it contains your local password
2. **Never use absolute paths** — always use relative paths or `%~dp0` in .bat files
3. **No `.class` files** — the `.gitignore` excludes `out/` and `target/`
4. **One feature per PR** — keep pull requests focused and small
5. **Test before pushing** — run `build.bat` and verify the app starts

## Package Ownership

| Package | Owner | Files |
|---------|-------|-------|
| `db` | Student 1 | `DatabaseManager.java` |
| `models` | Student 1 | All model classes |
| `utils` | Student 1 | All utility classes |
| `ai` | Student 4 | `AnomalyDetector`, `ConsumptionPredictor` |
| `gui` (Admin*) | Student 2 | `AdminDashboard`, `BillingPanel`, `MeterReadingPanel`, etc. |
| `gui` (Customer*) | Student 3 | `CustomerDashboard`, `CustomerBillsPanel`, etc. |
| `gui` (Shared) | All | `UITheme`, `BackgroundPanel`, `LoginFrame` — discuss before changing |
