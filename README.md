# Task Manager Application

![Java](https://img.shields.io/badge/Java-21-orange)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.5-brightgreen)
![React](https://img.shields.io/badge/React-19-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-blue)
![Docker](https://img.shields.io/badge/Docker-Compose-blue)
![CI](https://img.shields.io/badge/GitHub%20Actions-CI-success)

## 📝 Overview

A full-stack CRUD application for managing projects and their associated tasks. The application is built with **Java Spring Boot** on the backend, **React.js** on the frontend, and **PostgreSQL** for persistent data storage.

The entire stack is containerized and can be started with a single Docker Compose command.

### Key highlights

- ✅ RESTful API using Spring Boot
- ⚛️ Responsive React frontend
- 🗃️ PostgreSQL database
- 🛫 Flyway database migrations
- 🐳 Multi-stage Docker builds
- 🌐 Nginx frontend server and reverse proxy
- 💾 Persistent PostgreSQL storage
- 🧪 JUnit 5 and Mockito tests
- 🔄 GitHub Actions continuous integration
- 📖 OpenAPI and Swagger documentation

---

## 🚀 Features

- Create, view, update, and delete projects
- Create, view, update, and delete tasks
- Associate tasks with individual projects
- Assign task statuses and priorities
- Display real-time UI updates
- Validate incoming backend requests
- Confirm destructive actions through modal dialogs
- Navigate between project and task pages using React Router
- Persist application data in PostgreSQL
- Automatically apply database migrations during startup
- Access backend APIs through an Nginx reverse proxy

---

## 🛠️ Tech Stack

| Layer                  | Technologies                                         |
| ---------------------- | ---------------------------------------------------- |
| Backend                | Java 21, Spring Boot 3.5, Hibernate, Spring Data JPA |
| Frontend               | React.js 19, Axios, React Router, React Icons        |
| Database               | PostgreSQL 17                                        |
| Database migrations    | Flyway                                               |
| Web server             | Nginx                                                |
| Testing                | JUnit 5, Mockito                                     |
| Backend build          | Maven Wrapper                                        |
| Frontend build         | npm, Create React App                                |
| Containerization       | Docker, Docker Compose                               |
| Continuous integration | GitHub Actions                                       |
| API documentation      | SpringDoc OpenAPI, Swagger UI                        |

---

## 🏗️ Application Architecture

```text
Browser
   |
   | http://localhost:3000
   v
React Frontend
Nginx Web Server
   |
   | /api/*
   v
Spring Boot Backend
Port 8080
   |
   v
PostgreSQL Database
Port 5432
```

Nginx serves the optimized React production build and forwards requests beginning with `/api` to the Spring Boot backend.

For example:

```text
Browser request:
http://localhost:3000/api/projects/all

Nginx forwards it to:
http://backend:8080/projects/all
```

The services communicate through the internal Docker Compose network.

---

## 📁 Project Structure

```text
task-manager-springboot-reactjs/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── backend-springboot/
│   ├── .dockerignore
│   ├── Dockerfile
│   ├── mvnw
│   ├── pom.xml
│   └── src/
│       ├── main/
│       │   ├── java/
│       │   └── resources/
│       │       ├── application.properties
│       │       └── db/
│       │           └── migration/
│       │               ├── V1__init_schema.sql
│       │               └── V2__convert_task_enums_to_varchar.sql
│       └── test/
│           └── java/
│
├── frontend-reactjs/
│   ├── .dockerignore
│   ├── Dockerfile
│   ├── nginx.conf
│   ├── package.json
│   ├── package-lock.json
│   ├── public/
│   └── src/
│       ├── api/
│       ├── components/
│       ├── pages/
│       ├── App.js
│       ├── index.js
│       └── styles.css
│
├── compose.yaml
└── README.md
```

---

# 🐳 Run with Docker Compose

Running the application through Docker Compose is the recommended setup.

## Prerequisites

Install the following:

- Docker Desktop
- Docker Compose

Docker Compose is included with current Docker Desktop installations.

Verify the installation:

```bash
docker --version
docker compose version
```

---

## 1. Clone the repository

```bash
git clone https://github.com/SyedMuhammadHuzaiffa/task-manager-springboot-reactjs.git
cd task-manager-springboot-reactjs
```

---

## 2. Start the complete application

From the project root, run:

```bash
docker compose up --build -d
```

This command will:

1. Download the required base images
2. Build the Spring Boot backend image
3. Build the React production frontend
4. Configure Nginx
5. Start PostgreSQL
6. Wait for PostgreSQL to become healthy
7. Start the Spring Boot backend
8. Run the Flyway migrations
9. Start the React and Nginx frontend

The first build may take longer because Docker must download the Java, Node.js, Nginx, and PostgreSQL images and install project dependencies.

Later builds should be faster because Docker reuses cached layers.

---

## 3. Check container status

```bash
docker compose ps
```

A successful result should show three running containers:

```text
task-manager-frontend
task-manager-backend
task-manager-postgres
```

The PostgreSQL container should display a healthy status.

---

## 4. Access the application

| Service              | Address                                     |
| -------------------- | ------------------------------------------- |
| Frontend application | http://localhost:3000                       |
| Backend API          | http://localhost:8080                       |
| Swagger UI           | http://localhost:8080/swagger-ui/index.html |
| OpenAPI JSON         | http://localhost:8080/v3/api-docs           |
| PostgreSQL           | localhost:5432                              |

The frontend communicates with the backend through:

```text
http://localhost:3000/api
```

---

## 5. View application logs

View logs from every service:

```bash
docker compose logs -f
```

View backend logs only:

```bash
docker compose logs -f backend
```

View frontend and Nginx logs:

```bash
docker compose logs -f frontend
```

View PostgreSQL logs:

```bash
docker compose logs -f postgres
```

Press `Control + C` to stop following the logs. This does not stop the containers.

---

## 6. Stop the application

```bash
docker compose down
```

This stops and removes the containers and Docker Compose network.

The PostgreSQL data remains stored in the persistent Docker volume.

---

## 7. Stop the application and delete database data

```bash
docker compose down -v
```

> [!WARNING]
> This command permanently removes the PostgreSQL Docker volume and all locally stored application data.

---

## 8. Restart the application

```bash
docker compose up -d
```

To rebuild the application before restarting:

```bash
docker compose up --build -d
```

---

## 9. Rebuild an individual service

Rebuild and restart only the backend:

```bash
docker compose up --build -d backend
```

Rebuild and restart only the frontend:

```bash
docker compose up --build -d frontend
```

---

## 🐘 PostgreSQL Configuration

The Docker Compose setup creates a PostgreSQL database using the following development configuration:

```text
Database: task_manager_db
Username: postgres
Password: hasbi
Port: 5432
```

The backend connects to PostgreSQL using the internal Docker hostname:

```text
postgres
```

Therefore, the backend database URL inside Docker is:

```text
jdbc:postgresql://postgres:5432/task_manager_db
```

PostgreSQL data is stored in the named Docker volume:

```text
postgres_data
```

---

## 🔐 Environment-Based Database Configuration

The Spring Boot backend supports database configuration through environment variables:

| Variable      | Purpose                        |
| ------------- | ------------------------------ |
| `DB_URL`      | PostgreSQL JDBC connection URL |
| `DB_USERNAME` | PostgreSQL username            |
| `DB_PASSWORD` | PostgreSQL password            |

The application includes local development defaults:

```properties
spring.datasource.url=${DB_URL:jdbc:postgresql://localhost:5432/task_manager_db}
spring.datasource.username=${DB_USERNAME:postgres}
spring.datasource.password=${DB_PASSWORD:hasbi}
```

Docker Compose overrides these defaults for container-to-container communication.

> [!IMPORTANT]
> The included credentials are suitable only for local development. Production deployments should use secure secrets and strong credentials.

---

## 🛫 Flyway Database Migrations

Flyway automatically manages the PostgreSQL schema when the backend starts.

The migration files are located in:

```text
backend-springboot/src/main/resources/db/migration/
```

Current migrations:

```text
V1__init_schema.sql
V2__convert_task_enums_to_varchar.sql
```

Flyway records applied migrations in the following PostgreSQL table:

```text
flyway_schema_history
```

To inspect the migration history:

```bash
docker compose exec postgres psql \
  -U postgres \
  -d task_manager_db \
  -c "SELECT installed_rank, version, description, success FROM flyway_schema_history;"
```

---

## 🔎 Inspect the Database

List all database tables:

```bash
docker compose exec postgres psql \
  -U postgres \
  -d task_manager_db \
  -c "\dt"
```

View all projects:

```bash
docker compose exec postgres psql \
  -U postgres \
  -d task_manager_db \
  -c "SELECT * FROM project;"
```

View all tasks:

```bash
docker compose exec postgres psql \
  -U postgres \
  -d task_manager_db \
  -c "SELECT * FROM task;"
```

Open an interactive PostgreSQL shell:

```bash
docker compose exec postgres psql \
  -U postgres \
  -d task_manager_db
```

Exit the PostgreSQL shell with:

```text
\q
```

---

# 💻 Local Development Without Docker

The backend and frontend can also be run directly on the host machine.

## Prerequisites

Install:

- Java 21 or newer
- Node.js
- npm
- PostgreSQL
- Git

The Maven Wrapper is included in the repository, so a separate Maven installation is not required.

---

## 🔧 Backend Setup

### 1. Start PostgreSQL

Create a PostgreSQL database named:

```text
task_manager_db
```

Default local credentials expected by the application:

```text
Username: postgres
Password: hasbi
```

You can also provide custom credentials through environment variables.

Example:

```bash
export DB_URL=jdbc:postgresql://localhost:5432/task_manager_db
export DB_USERNAME=postgres
export DB_PASSWORD=your_password
```

---

### 2. Run the backend

```bash
cd backend-springboot
chmod +x mvnw
./mvnw spring-boot:run
```

The backend will be available at:

```text
http://localhost:8080
```

Flyway will automatically apply pending migrations during startup.

---

### 3. Run backend tests

```bash
cd backend-springboot
./mvnw clean test
```

The project currently contains:

```text
19 backend tests
```

These tests cover:

- Spring application context startup
- Project service operations
- Task service operations
- Repository interactions using Mockito

---

## ⚛️ Frontend Setup

From the project root:

```bash
cd frontend-reactjs
npm ci
npm start
```

The development frontend will be available at:

```text
http://localhost:3000
```

By default, the frontend API client uses:

```text
http://localhost:8080
```

The API address can be overridden using:

```bash
REACT_APP_API_URL=http://localhost:8080 npm start
```

---

## Build the Frontend for Production

```bash
cd frontend-reactjs
npm ci
npm run build
```

The optimized production files will be generated inside:

```text
frontend-reactjs/build/
```

---

# 📡 API Endpoints

## Project Endpoints

| Action            | Endpoint                | Method |
| ----------------- | ----------------------- | ------ |
| Get all projects  | `/projects/all`         | GET    |
| Get project by ID | `/projects/{id}`        | GET    |
| Create project    | `/projects/add`         | POST   |
| Update project    | `/projects/update/{id}` | PUT    |
| Delete project    | `/projects/delete/{id}` | DELETE |

## Task Endpoints

| Action               | Endpoint                     | Method |
| -------------------- | ---------------------------- | ------ |
| Get task by ID       | `/tasks/{id}`                | GET    |
| Get tasks by project | `/tasks/project/{projectId}` | GET    |
| Create task          | `/tasks/add`                 | POST   |
| Update task          | `/tasks/update/{id}`         | PUT    |
| Delete task          | `/tasks/delete/{id}`         | DELETE |

---

## Example: Create a Project

Through the Nginx reverse proxy:

```bash
curl -X POST http://localhost:3000/api/projects/add \
  -H "Content-Type: application/json" \
  -d '{
    "name": "DevOps Task Manager",
    "description": "A containerized Spring Boot and React task manager"
  }'
```

Directly through the backend:

```bash
curl -X POST http://localhost:8080/projects/add \
  -H "Content-Type: application/json" \
  -d '{
    "name": "DevOps Task Manager",
    "description": "A containerized Spring Boot and React task manager"
  }'
```

---

## Example: Create a Task

```bash
curl -X POST http://localhost:3000/api/tasks/add \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Configure CI/CD",
    "description": "Create GitHub Actions workflow",
    "status": "TODO",
    "priority": "HIGH",
    "projectId": 1
  }'
```

---

## Example: Get Tasks for a Project

```bash
curl http://localhost:3000/api/tasks/project/1
```

Format the JSON response using Python:

```bash
curl -s http://localhost:3000/api/tasks/project/1 | python3 -m json.tool
```

---

# 🔍 API Documentation

The backend uses SpringDoc OpenAPI to generate API documentation automatically.

After starting the application, open:

```text
http://localhost:8080/swagger-ui/index.html
```

The raw OpenAPI specification is available at:

```text
http://localhost:8080/v3/api-docs
```

Test the OpenAPI endpoint from the terminal:

```bash
curl -i http://localhost:8080/v3/api-docs
```

---

# 🔄 Continuous Integration

The project includes a GitHub Actions CI workflow located at:

```text
.github/workflows/ci.yml
```

The workflow runs when:

- Code is pushed to `master`
- Code is pushed to `devops-implementation`
- A pull request targets `master`

## CI Jobs

### Backend Tests

The backend job:

- Starts a PostgreSQL 17 service container
- Waits for PostgreSQL to become healthy
- Configures Java 21
- Restores the Maven dependency cache
- Executes all backend tests

Command executed:

```bash
./mvnw clean test -B
```

### Frontend Build

The frontend job:

- Configures Node.js 22
- Restores the npm dependency cache
- Installs dependencies using `npm ci`
- Creates a React production build

Command executed:

```bash
npm run build
```

### Docker Image Builds

After the backend and frontend jobs pass, the Docker job:

- Configures Docker Buildx
- Builds the backend Docker image
- Builds the frontend Docker image
- Uses GitHub Actions layer caching
- Verifies that both Dockerfiles build successfully
- Does not publish the images

---

## Check Workflow Runs with GitHub CLI

List recent workflow runs:

```bash
gh run list --limit 5
```

List runs for the master branch:

```bash
gh run list --branch master --limit 5
```

Watch an active workflow:

```bash
gh run watch
```

View a specific failed workflow:

```bash
gh run view RUN_ID --log-failed
```

---

# 🐳 Docker Implementation Details

## Backend Image

The backend uses a multi-stage Docker build.

### Builder stage

- Uses Eclipse Temurin Java 21 JDK
- Downloads Maven dependencies
- Builds the executable Spring Boot JAR

### Runtime stage

- Uses a smaller Java 21 JRE image
- Copies only the built JAR
- Creates a non-root `spring` user
- Runs the application as the non-root user
- Exposes port `8080`

This reduces the final image size and avoids shipping build tools in the runtime container.

---

## Frontend Image

The frontend also uses a multi-stage Docker build.

### Builder stage

- Uses Node.js 22
- Installs exact dependencies with `npm ci`
- Creates an optimized React production build

### Runtime stage

- Uses Nginx Alpine
- Serves the generated static files
- Supports React Router fallback routes
- Proxies `/api` requests to the backend
- Applies long-term caching to static assets
- Exposes port `80`

Docker Compose maps the frontend container to:

```text
localhost:3000
```

---

## Nginx Reverse Proxy

The Nginx configuration contains an API proxy similar to:

```nginx
location /api/ {
    proxy_pass http://backend:8080/;
    proxy_http_version 1.1;

    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
}
```

The trailing slash in:

```nginx
proxy_pass http://backend:8080/;
```

causes Nginx to remove the `/api/` prefix before forwarding the request.

For example:

```text
/api/projects/all
```

is forwarded to:

```text
/projects/all
```

---

# 🧪 Testing

The backend tests use:

- JUnit 5
- Mockito
- Spring Boot Test
- Maven Surefire

Run the complete backend test suite:

```bash
cd backend-springboot
./mvnw clean test
```

Expected summary:

```text
Tests run: 19
Failures: 0
Errors: 0
Skipped: 0
BUILD SUCCESS
```

---

# 🔧 Useful Commands

## Start the stack

```bash
docker compose up --build -d
```

## Check containers

```bash
docker compose ps
```

## Follow all logs

```bash
docker compose logs -f
```

## Restart the backend

```bash
docker compose restart backend
```

## Rebuild the backend

```bash
docker compose up --build -d backend
```

## Rebuild the frontend

```bash
docker compose up --build -d frontend
```

## Stop the stack

```bash
docker compose down
```

## Remove the stack and database volume

```bash
docker compose down -v
```

## List Docker images

```bash
docker images
```

## List Docker volumes

```bash
docker volume ls
```

---

# ⚠️ Known Development Warnings

The frontend currently uses Create React App and may display warnings concerning:

- Deprecated transitive npm dependencies
- Outdated Browserslist data
- Unused imports
- Dependency vulnerabilities reported by `npm audit`

These warnings do not currently prevent the application or CI production build from succeeding.

Avoid running the following without reviewing its impact:

```bash
npm audit fix --force
```

A forced audit fix may introduce breaking dependency changes.

---

# 🔐 Future Authentication

Authentication is not currently implemented.

A future version could add JWT-based authentication using:

- Spring Security
- User and role entities
- Registration and login endpoints
- Password hashing with BCrypt
- JWT access tokens
- JWT request filters
- Role-based authorization
- Axios authentication interceptors
- Protected React routes

Tokens should preferably be handled using secure HTTP-only cookies rather than storing sensitive long-lived credentials in browser local storage.

---

# 🌐 Future Improvements

Potential future enhancements include:

- JWT authentication and authorization
- User accounts and project ownership
- Role-based access control
- Frontend component tests
- Backend integration tests with Testcontainers
- End-to-end tests
- Docker image publishing to GitHub Container Registry
- Automated deployment pipeline
- Production secrets management
- HTTPS configuration
- Monitoring and health dashboards
- Prometheus metrics
- Grafana dashboards
- Centralized application logs
- Kubernetes deployment manifests
- Terraform infrastructure
- Internationalization using `react-i18next`
- Migration from Create React App to Vite
- Improved task filtering and search
- Due dates and task assignments
- Pagination and sorting
- Dark mode

---

# 📽 Demo Video

[Watch the Task Manager demonstration on Google Drive](https://drive.google.com/file/d/1QQrmuyf4VwI6vsNJljS5FxeyRALFXzE2/view?usp=sharing)

---

# 👤 Author

**Syed Muhammad Huzaifa**

- GitHub: [SyedMuhammadHuzaiffa](https://github.com/SyedMuhammadHuzaiffa)

---

# 📄 License

No license has currently been specified for this repository.
