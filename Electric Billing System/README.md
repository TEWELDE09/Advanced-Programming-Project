# AI-Enhanced Electric Billing System

A Java Swing desktop application for managing electricity billing, customers, meters, payments, and AI-powered analytics.

---

## 🚀 Quick Start

### Prerequisites
- Java JDK 8 or higher
- MySQL Server (or XAMPP)

### Setup Steps

1. **Start MySQL**
   - If using XAMPP: Open XAMPP Control Panel → Start MySQL
   - Or start MySQL service

2. **Create Database**
   ```bash
   mysql -u root -p < database/schema.sql
   ```

3. **Configure Database Connection**
   ```bash
   copy config\db.properties.example config\db.properties
   ```
   Edit `config/db.properties` with your MySQL credentials:
   ```properties
   db.url=jdbc:mysql://localhost:3306/electric_billing_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
   db.user=root
   db.password=YOUR_PASSWORD
   ```

4. **Build & Run**
   ```bash
   build.bat
   run.bat
   ```

5. **Login**
   - Username: `admin`
   - Password: `admin123`

---

## 🔧 Running from VS Code

If you get "MySQL JDBC Driver not found" error when running from VS Code:

1. **Reload VS Code Window:**
   - Press `Ctrl+Shift+P`
   - Type: `Java: Clean Java Language Server Workspace`
   - Press Enter
   - Click "Reload and delete"
   - Wait for Java extension to reload

2. **Or use the terminal in VS Code:**
   - Press `` Ctrl+` ``
   - Run: `build.bat` then `run.bat`

---

## Project Structure

```
Electric Billing System/
├── config/
│   ├── db.properties.example   ← Copy to db.properties and set your credentials
│   └── db.properties           ← Git-ignored: your local DB settings
├── database/
│   ├── schema.sql              ← Run this first to create the database
│   ├── migrate.sql             ← Migration v1
│   └── migrate_v2.sql          ← Migration v2
├── lib/                        ← All required JAR dependencies
├── resources/
│   └── profiles/               ← User profile pictures (git-ignored)
├── src/main/java/
│   ├── Main.java               ← Application entry point
│   │
│   ├── db/                     ── DATABASE MODULE ──────────────────────────
│   │   └── DatabaseManager.java    Singleton DB connection, reads config/db.properties
│   │
│   ├── models/                 ── SHARED MODELS ────────────────────────────
│   │   ├── User.java
│   │   ├── Customer.java
│   │   ├── Bill.java
│   │   ├── Payment.java
│   │   ├── Meter.java
│   │   ├── MeterReading.java
│   │   └── Tariff.java
│   │
│   ├── utils/                  ── SHARED UTILITIES ─────────────────────────
│   │   ├── AuditLogger.java        Action audit trail
│   │   ├── BillCalculator.java     Billing logic & tariff tiers
│   │   ├── EmailService.java       SMTP email notifications
│   │   ├── ExcelExporter.java      Export tables to .xls
│   │   ├── PasswordUtils.java      SHA-256 hashing & verification
│   │   ├── PDFGenerator.java       iText PDF bill generation
│   │   ├── ProfilePicUtils.java    Profile picture file management
│   │   ├── SessionManager.java     Login session & lockout tracking
│   │   └── SystemSettings.java     System-wide settings from DB
│   │
│   ├── ai/                     ── AI MODULE ────────────────────────────────
│   │   ├── AnomalyDetector.java    Z-score anomaly detection
│   │   └── ConsumptionPredictor.java  Moving-average consumption forecast
│   │
│   └── gui/                    ── UI MODULE ─────────────────────────────────
│       │
│       ├── Shared UI
│       │   ├── UITheme.java        Colors, fonts, buttons, cards (design system)
│       │   ├── BackgroundPanel.java
│       │   ├── AvatarPanel.java
│       │   ├── FormDialog.java
│       │   ├── LoginFrame.java
│       │   └── RegisterDialog.java
│       │
│       ├── Admin Module
│       │   ├── AdminDashboard.java
│       │   ├── AdminHomePanel.java
│       │   ├── AdminProfilePanel.java
│       │   ├── CustomerManagementPanel.java
│       │   ├── MeterManagementPanel.java
│       │   ├── MeterReadingPanel.java
│       │   ├── BillingPanel.java
│       │   ├── PaymentPanel.java
│       │   ├── TariffPanel.java
│       │   ├── AIAnalyticsPanel.java
│       │   ├── AnomalyPanel.java
│       │   ├── DisputesPanel.java
│       │   ├── ReportsPanel.java
│       │   ├── AuditLogPanel.java
│       │   └── SettingsPanel.java
│       │
│       └── Customer Module
│           ├── CustomerDashboard.java
│           ├── CustomerHomePanel.java
│           ├── CustomerBillsPanel.java
│           ├── CustomerPaymentPanel.java
│           ├── CustomerReadingsPanel.java
│           ├── CustomerUsageChartPanel.java
│           ├── CustomerAIPanel.java
│           ├── CustomerNotificationsPanel.java
│           ├── CustomerSupportPanel.java
│           └── CustomerProfilePanel.java
└── pom.xml                     ← Maven build (Java 11, all dependencies declared)
```

---

## Module Responsibilities

| Module | Owner | Description |
|--------|-------|-------------|
| **Database** | Student 1 | `db/` + `models/` + `utils/` — DB connection, data models, shared utilities |
| **Admin** | Student 2 | `gui/Admin*` + `gui/Billing*` + `gui/Meter*` + `gui/Tariff*` etc. — Admin portal |
| **Customer** | Student 3 | `gui/Customer*` — Customer portal (bills, payments, AI, support) |
| **AI & Reports** | Student 4 | `ai/` + `gui/AIAnalyticsPanel` + `gui/ReportsPanel` — Predictions & analytics |

---

## Getting Started

### Prerequisites
- Java 11 or higher
- MySQL 8.0 or higher
- Maven 3.6+ (optional — `build.bat` works without Maven)

### 1. Clone the repository
```bash
git clone https://github.com/your-org/ElectricBillingSystem.git
cd ElectricBillingSystem
```

### 2. Set up the database
```sql
-- In MySQL Workbench or CLI:
source database/schema.sql
```

### 3. Configure your database connection
```bash
copy config\db.properties.example config\db.properties
```
Then edit `config/db.properties`:
```properties
db.url=jdbc:mysql://localhost:3306/electric_billing_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
db.user=root
db.password=your_password_here
```

### 4. Build and run

**Option A — build.bat (Windows, no Maven needed):**
```bat
build.bat
```

**Option B — Maven:**
```bash
mvn clean package
java -cp "target/ElectricBillingSystem-1.0.0.jar;lib/*" Main
```

### Default login credentials
| Username | Password | Role |
|----------|----------|------|
| `admin`  | `admin123` | Admin |
| `customer1` | `admin123` | Customer |
| `customer2` | `admin123` | Customer |

---

## Git Workflow

```
main          ← stable, production-ready
├── develop   ← integration branch (merge PRs here)
├── feature/admin-module
├── feature/customer-module
├── feature/database-module
└── feature/ai-reports
```

- Never commit directly to `main`
- Each student works on their own feature branch
- Open a Pull Request to `develop` when a feature is complete
- `config/db.properties` is git-ignored — never commit credentials

---

## Dependencies (all in `lib/` and `pom.xml`)

| Library | Version | Purpose |
|---------|---------|---------|
| mysql-connector-j | 8.0.33 | MySQL JDBC driver |
| itextpdf | 5.5.13.3 | PDF bill generation |
| javax.mail | 1.6.2 | Email notifications |
| poi + poi-ooxml | 5.2.5 | Excel export |
| commons-collections4 | 4.4 | POI dependency |
| commons-compress | 1.24.0 | POI dependency |
| commons-io | 2.15.1 | File utilities |
| xmlbeans | 5.1.1 | POI dependency |
| log4j-api | 2.21.1 | Logging |
