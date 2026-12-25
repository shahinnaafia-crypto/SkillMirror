# SkillMirror — Job Readiness Analyzer

SkillMirror is a full-stack Spring Boot web application built for IT students preparing for job interviews. It compares a student's resume against a job description using a transparent, database-backed skill dictionary, explains a readiness score, generates a prioritized learning roadmap, and tracks study progress with real charts.

## Tech Stack
- **Java 17 / 21** (currently set to `17` in `pom.xml` to match locally installed JDK 17.0.12; change `<java.version>` to `21` once JDK 21 is installed)
- **Spring Boot 4.2.1** (`spring-boot-starter-webmvc`, Data JPA, Spring Security 7, Bean Validation, BCrypt)
- **MySQL 8.x** (`skillmirror_db` for the app, `skillmirror_test` for automated tests)
- **Apache PDFBox 3.0.8** (PDF text extraction)
- **HTML, CSS, vanilla JavaScript**, **Bootstrap 5.3.9**, **Chart.js 4.6.4** (pinned CDN versions)
- **JUnit 5 & Spring Boot Test**

## Architecture
One Spring Boot application serves:
- Static frontend pages from `src/main/resources/static/`
- REST API endpoints under `/api/**`

Packages under `com.skillmirror`:
- `config` — Spring Security 7 filter chain, session cookies, and SPA CSRF configuration
- `controller` — thin HTTP controllers (no business logic)
- `service` — business rules (auth, profile, resume upload, skill extraction, analysis, roadmap, dashboard)
- `repository` — Spring Data JPA interfaces
- `entity` — JPA entities mapped strictly to `schema.sql` (one-directional relationships only)
- `dto` — Java `record` request/response objects (entities are never returned directly)
- `security` — `UserDetailsService`, `CsrfCookieFilter`, JSON 401/403 handlers
- `exception` — custom exceptions and central `@RestControllerAdvice` handler
- `util` — pure matching, scoring, PDF validation, and JSON data-file helpers

## Transparent Matching Limitation
SkillMirror uses **deterministic dictionary and alias matching**, **not AI or machine learning**.
- It accurately avoids common substring traps (`Java` inside `JavaScript`, `SQL` inside `MySQL`/`PostgreSQL`, `Git` inside `GitHub`, `C` inside `C++`/`C#`/lowercase prose, and `JS` inside `Node.js`).
- However, it cannot understand negation or context — for example, a sentence such as *"I do not know Java"* will still match the keyword `Java`.
- Readiness scores are **keyword-based estimates only**, not a guarantee of interview selection or hiring.

## Fresh-Clone Setup

### 1. Prerequisites
Install:
- **JDK 17 or JDK 21** (set `JAVA_HOME` and add `%JAVA_HOME%\bin` to `PATH`)
- **Apache Maven 3.9+** (add `bin` to `PATH`)
- **MySQL Server 8.x** (running on `localhost:3306`)
- **Git** (optional for version control)

### 2. Create the two MySQL databases
Open MySQL Workbench or `mysql.exe` and run:
```sql
CREATE DATABASE IF NOT EXISTS skillmirror_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS skillmirror_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```
Tables and the 30-skill dictionary are created automatically on startup by `schema.sql` and `data.sql`, and validated by Hibernate (`ddl-auto=validate`).

### 3. Set environment variables (never commit passwords!)
In PowerShell:
```powershell
$env:DB_USERNAME="root"
$env:DB_PASSWORD="your_mysql_password"
```
To persist them permanently for your Windows user account, use **Edit the system environment variables** or `setx`.

### 4. Run tests and start the app
```powershell
mvn clean test
mvn spring-boot:run
```
Then open `http://localhost:8080`.

## Adding a New Skill or Roadmap Task (No Java Changes!)
- **New skill / single-target alias:** add an `INSERT IGNORE` row to `src/main/resources/data.sql`.
- **Compound alias (e.g. `DSA -> Data Structures + Algorithms`):** edit `src/main/resources/data/compound-aliases.json`.
- **Study task templates:** edit `src/main/resources/data/roadmap-templates.json`.

## Docs
- [Database Schema & Relationships](docs/database.md)
- [Interview Guide & Auth/CSRF Flow](docs/interview-guide.md)
- [Stage-by-Stage Learning Summary](docs/learning/stage-summary.md)
- [Postman Collection](docs/postman/SkillMirror.postman_collection.json)
