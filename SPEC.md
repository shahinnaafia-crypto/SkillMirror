# SkillMirror – Job Readiness Analyzer

## 1. Goal
A full-stack web app that compares a student's resume with a job description, shows matched and missing skills, explains a readiness score, creates a learning roadmap and tracks progress. It is an individual student project for job interviews in January 2027. A complete, working core matters more than extra features.

## 2. Tech stack
- Java 21 (configured to Java 17 initially because JDK 17.0.12 is installed locally; update `<java.version>` to 21 once JDK 21 is installed)
- Maven (with wrapper), Spring Boot 4.2.1
- Spring MVC (`spring-boot-starter-webmvc`), Spring Data JPA, Spring Security, Bean Validation, BCrypt
- MySQL 8.4 LTS (compatible with MySQL 8.0.46 installed locally)
- Apache PDFBox 3.0.8
- HTML, CSS, vanilla JavaScript, Bootstrap 5.3.9, Chart.js 4.6.4 (pinned CDN versions)
- JUnit 5 and Spring Boot Test

No React, Docker, microservices or paid APIs.

## 3. Architecture
One Spring Boot application serving the frontend from `src/main/resources/static` and the REST API under `/api`.

Packages under `com.skillmirror`: `config`, `controller`, `service`, `repository`, `entity`, `dto`, `security`, `exception`, `util`.
Controllers only handle HTTP. Business logic lives in services. Entities are never returned directly from the API.

Authentication: Spring Security session cookie (no JWT). CSRF protection stays ON and configured for a JavaScript frontend (`csrf.spa()` + `CsrfCookieFilter`).

## 4. Exact business rules
- Case-insensitive, whole-word or whole-phrase matching. No duplicates.
- `Java` must not match inside `JavaScript`.
- `SQL` must not match inside `MySQL` or `PostgreSQL`.
- `Git` must not match inside `GitHub`.
- `C` must not match `C++` or `C#`. Match `C` only as a standalone capital `C`.
- `JS` must not match inside names such as `Node.js`.
- `score = matched required skills / unique required skills * 100`, rounded to 2 decimals.
- If no required skills are detected, do not calculate a score and do not save the analysis.
- Missing skill priority: `HIGH` if it appears in the job title or at least twice in the description; otherwise `MEDIUM`.
- Roadmap: 3 to 5 task templates per skill in a data file. Tasks created only for missing skills. Never duplicate tasks for the same user and skill; keep existing progress. Deleting an analysis must not delete task progress.

## 5. Acceptance test
Job title: `Java Developer`
Job description: `We are looking for a Java Developer with knowledge of Java, OOP, Spring Boot, REST API, MySQL, Git, and HTML.`
Resume: `I have knowledge of Java, OOP, MySQL, HTML, CSS, and Python. I have developed basic web applications and practiced database queries.`

Expected: required = 7; matched = Java, OOP, MySQL, HTML; missing = Spring Boot, REST API, Git; additional = CSS, Python; score = 57.14%. Analysis is saved and tasks are created for the 3 missing skills.
