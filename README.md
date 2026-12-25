# SkillNest V2
SkillNest is a learning platform that allows learners to discover courses, register for an account, enroll in courses and follow their learning progress.
Administrators can manage courses and lessons.

## 2. Technologies

- HTML5
- CSS3
- PHP
- MySQL
- PDO
- Docker
- Docker Compose
- Git and GitHub

## 3. Project Structure

```text
skillnestv2/
├── admin/
├── src/
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
├── docs/
├── screenshots/
├── Dockerfile
├── docker-compose.yml
└── README.md
```

## 4. Database Design

The database contains five tables:

1. categories
2. courses
3. users
4. lessons
5. enrollments

### Entity Relationship Diagram

![SkillNest ERD](docs/erd.png)

## 5. Use Case Diagram

![SkillNest Use Case](docs/use-case-diagram.png)

## 6. Installation

Clone the repository:

```bash
git clone (https://github.com/jamal7-codes/skillnest-v2)
cd skillnestv2
```

Build and start the containers:

```bash
docker compose up -d --build
```

Check containers:

```bash
docker ps
```

Open the application:

http://localhost:8080

## 7. Database Scripts

The SQL scripts are located in the `sql/` directory.

- `schema.sql`: Creates the database and tables.
- `seed.sql`: Inserts test data.
- `queries.sql`: Contains SQL queries for the project.

## 8. Test Accounts

### Administrator

- Email: [ADMIN_EMAIL]
- Password: [ADMIN_PASSWORD]

### Learner

- Email: [LEARNER_EMAIL]
- Password: [LEARNER_PASSWORD]

## 9. students_count Explanation

The `students_count` value represents the number of learners enrolled in a course.

It is calculated using a SQL query with:

- `COUNT()`
- `JOIN`
- `GROUP BY`

It counts the enrollments associated with each course.

## 10. Security Tests

The project includes the following security practices:

- Password hashing using `password_hash()`.
- Password verification using `password_verify()`.
- PDO prepared statements to prevent SQL injection.
- `htmlspecialchars()` to escape displayed HTML.
- Session management for authenticated users.
- Server-side validation of form inputs.

Security tests should verify that invalid input is rejected and unauthorized users cannot access protected pages.
 

## 13. Git Workflow

The project uses Git branches, meaningful commits and Pull Requests to organize development.

 

**Project:** SkillNest V2  
 
