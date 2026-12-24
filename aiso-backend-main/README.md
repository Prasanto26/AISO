# AISO – AI Software Engineering Orchestrator

**An open-source AI-powered platform designed to orchestrate the software engineering lifecycle.**

<p align="center">
  <strong>Analyze. Design. Build. Review. Test. Deliver.</strong>
</p>

---

## Overview

AISO (AI Software Engineering Orchestrator) is an AI-powered software engineering platform designed to help developers move from an initial problem statement to a structured, tested, and documented software solution.

Instead of relying on a single AI assistant, AISO aims to coordinate multiple specialized AI agents through a central orchestration engine.

Each agent focuses on a specific software engineering responsibility, while the orchestrator manages workflows, context, execution, and human approvals.

## Vision

To build an extensible, reliable, and production-oriented AI software engineering system that assists developers throughout the complete software development lifecycle.

## Core Objectives

- Convert problem statements into structured requirements.
- Generate software architecture and technical designs.
- Assist with code generation and implementation.
- Review code for quality, maintainability, and potential issues.
- Generate and execute tests in controlled environments.
- Identify bugs and suggest corrections.
- Generate technical documentation.
- Maintain human approval and control over sensitive operations.

## Planned AI Agents

| Agent | Responsibility |
|---|---|
| Problem Analyzer | Understands and analyzes the problem statement. |
| Requirement Engineer | Converts problems into structured requirements. |
| Architecture Designer | Designs system architecture and components. |
| Code Generator | Generates code based on approved requirements and designs. |
| Code Reviewer | Reviews code quality and identifies potential issues. |
| Testing & Debugging Agent | Assists with test generation and debugging. |
| Documentation Agent | Generates technical and project documentation. |

The Orchestrator coordinates these agents and manages the overall workflow.

## System Architecture

```text
                 React Frontend
                       |
                       v
              Spring Boot Backend
                       |
                       v
              Orchestration Engine
                       |
          +------------+------------+
          |            |            |
          v            v            v
      AI Agents    AI Provider   Workflow
                    Gateway      Management
          |            |
          +------------+
                       |
                       v
                  PostgreSQL
                       |
                       v
              Approval Management
                       |
                       v
             Controlled Execution
                (Sandbox Workers)
```

*Architecture represents the intended system design and will evolve during development.*

## Technology Stack

### Backend
- Java
- Spring Boot
- Spring Data JPA
- Spring Security
- Maven

### Frontend
- React
- JavaScript
- HTML
- CSS

### Database
- PostgreSQL
- Flyway Database Migrations

### Development Tools
- IntelliJ IDEA
- Visual Studio Code
- Git
- GitHub

### AI Integration
- Flexible multi-provider AI architecture (planned).

## Project Structure

```text
aiso/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/aiso/backend/
│       │       ├── config/
│       │       ├── common/
│       │       ├── security/
│       │       ├── infrastructure/
│       │       └── modules/
│       │           ├── user/
│       │           ├── project/
│       │           ├── workflow/
│       │           ├── agent/
│       │           ├── ai/
│       │           ├── approval/
│       │           ├── requirement/
│       │           ├── architecture/
│       │           ├── code/
│       │           ├── review/
│       │           ├── testing/
│       │           ├── documentation/
│       │           └── audit/
│       └── resources/
│           ├── application.yaml
│           └── db/
│               └── migration/
│                   └── V1__initial_schema.sql
├── pom.xml
└── README.md
```

The frontend and sandbox execution components will be added as development progresses.

## Key Engineering Principles

### 1. Human-in-the-Loop
Sensitive operations, particularly code execution and other potentially destructive actions, must require explicit human approval.

### 2. Modular Architecture
AISO starts with a modular monolithic backend to keep development and deployment manageable while preserving clear module boundaries.

### 3. AI Provider Flexibility
The system is intended to support multiple AI providers through a common integration layer.

### 4. Security First
- Secure password hashing.
- Authentication and authorization.
- Environment-based secret management.
- Controlled code execution.
- Audit logging.

### 5. Production-Oriented Development
The project is being designed with testing, scalability, reliability, maintainability, and observability in mind.

## Current Development Status

**Backend foundation**

- [x] Spring Boot project initialized.
- [x] Maven dependencies configured.
- [x] PostgreSQL 16 database connected.
- [x] Flyway migration configured.
- [x] Initial `users` database table created.
- [x] User Entity created.
- [x] User Repository created.
- [ ] User Service and password encoding configuration.
- [ ] User registration API.
- [ ] Authentication and authorization.
- [ ] Project management module.
- [ ] Workflow orchestration engine.
- [ ] AI provider integration.
- [ ] Specialized AI agents.
- [ ] Code review and testing workflows.
- [ ] Controlled sandbox execution.
- [ ] React frontend.

**Development is ongoing.** Planned capabilities are not yet represented as completed functionality.

## Getting Started

### Prerequisites

Install the following:

- Java Development Kit (JDK).
- Maven.
- PostgreSQL 16 or compatible version.
- IntelliJ IDEA or another Java IDE.
- Git.

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/aiso.git
cd aiso
```

Replace `YOUR_USERNAME` with your GitHub username.

### 2. Create the PostgreSQL Database

```sql
CREATE DATABASE aiso_db;
```

Create a dedicated application user and grant the required database privileges according to your local PostgreSQL setup.

### 3. Configure Environment Variables

Configure these variables in your development environment:

```env
DB_URL=jdbc:postgresql://localhost:5432/aiso_db
DB_USERNAME=aiso_app
DB_PASSWORD=YOUR_DATABASE_PASSWORD
```

Never commit real passwords, API keys, or other secrets to GitHub.

### 4. Run the Application

Using Maven:

```bash
mvn spring-boot:run
```

Or run `AisoBackendApplication.java` from IntelliJ IDEA.

The backend is configured to use port `8080` by default.

## Database Migrations

AISO uses Flyway to manage database schema changes.

Migration files are stored in:

```text
src/main/resources/db/migration/
```

Naming convention:

```text
V1__initial_schema.sql
V2__next_schema_change.sql
V3__another_schema_change.sql
```

Do not modify migrations that have already been applied to shared environments. Create a new version for subsequent schema changes.

## Security

Security is a core design requirement.

AISO intends to implement:

- Secure authentication and authorization.
- Password hashing.
- Role-based access control.
- Human approval for sensitive operations.
- Isolated code execution.
- Secret management.
- Audit trails for important actions.

**Never execute AI-generated code directly on the host machine.** Execution must be isolated and controlled.

## Roadmap

### Phase 1 – Backend Foundation
- Database integration.
- User management.
- Authentication and authorization.
- Project management.

### Phase 2 – AI Orchestration
- AI provider gateway.
- Agent registry.
- Workflow engine.
- Agent communication and context management.

### Phase 3 – Software Engineering Agents
- Requirement analysis.
- Architecture design.
- Code generation.
- Code review.
- Testing and debugging.
- Documentation generation.

### Phase 4 – Controlled Execution
- Sandbox infrastructure.
- Human approval workflow.
- Execution monitoring.
- Audit logging.

### Phase 5 – Frontend and Production Readiness
- React dashboard.
- Workflow visualization.
- Project workspace.
- Automated testing.
- Monitoring and deployment.
- Security hardening.

## Open Source

AISO is intended to be developed as an open-source project.

Contributions, suggestions, bug reports, and feature requests will be welcome.

Contribution guidelines will be added as the project matures.

## License

This project is intended to use the **Apache License 2.0**. The license file will be added to the repository before the first public release.

---

**AISO – Building an intelligent engineering system, not just another AI coding assistant.**
