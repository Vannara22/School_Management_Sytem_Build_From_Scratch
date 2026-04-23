# 🏫 School Management System

![MySQL](https://img.shields.io/badge/MySQL-Database-blue?logo=mysql)
![Python](https://img.shields.io/badge/Python-3.x-blue?logo=python)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange)
![Type](https://img.shields.io/badge/Type-Academic%20Project-purple)

## 📌 Project Overview

The **School Management System** is a database-driven application designed to digitize and manage core academic and administrative operations of a school. It provides structured data management for students, teachers, courses, enrollments, grades, and reporting.

This project applies **relational database design principles**, **SQL query optimization**, and **Python** to build a practical, real-world system from scratch.

> 🚧 **Status: In Progress** — Core database schema and modules are being developed.

---

## 🎯 Objectives

- Design a fully normalized relational database schema (3NF)
- Implement core school management modules
- Write complex SQL queries for reporting and analytics
- Apply stored procedures, triggers, and indexing for performance
- Build a Python interface to interact with the database

---

## 🗂️ System Modules

| Module | Description | Status |
|--------|-------------|--------|
| 👤 Student Management | Register, update, and track student records | 🔄 In Progress |
| 👨‍🏫 Teacher Management | Manage teacher profiles and assignments | 🔄 In Progress |
| 📚 Course Management | Define courses, credits, and schedules | 🔄 In Progress |
| 📝 Enrollment System | Enroll students in courses per semester | 🔄 In Progress |
| 📊 Grading System | Record and calculate student grades and GPA | ⏳ Planned |
| 📋 Reporting | Generate academic reports and transcripts | ⏳ Planned |
| 🔐 User Authentication | Role-based access (Admin, Teacher, Student) | ⏳ Planned |

---

## 🗄️ Database Design

### Entity Relationship Diagram (ERD)

Key entities and relationships:

```
STUDENT ──< ENROLLMENT >── COURSE ──< TEACHES >── TEACHER
   │                          │
   └── GRADE                  └── DEPARTMENT
```

### Core Tables

| Table | Key Columns |
|-------|-------------|
| `students` | `student_id`, `first_name`, `last_name`, `dob`, `gender`, `email` |
| `teachers` | `teacher_id`, `name`, `email`, `department_id` |
| `courses` | `course_id`, `course_name`, `credits`, `department_id` |
| `enrollments` | `enrollment_id`, `student_id`, `course_id`, `semester`, `year` |
| `grades` | `grade_id`, `enrollment_id`, `score`, `letter_grade`, `gpa_points` |
| `departments` | `department_id`, `department_name` |
| `semesters` | `semester_id`, `semester_name`, `year`, `start_date`, `end_date` |

### Normalization
- ✅ **1NF** — Atomic values, no repeating groups
- ✅ **2NF** — Full functional dependency on primary keys
- ✅ **3NF** — No transitive dependencies

---

## ⚙️ Technical Features (Planned)

- **Stored Procedures** — Automate GPA calculation and grade reporting
- **Triggers** — Auto-update timestamps and enforce business rules
- **Indexes** — Optimize query performance on frequently searched columns
- **Views** — Simplified reporting queries for academic records
- **Foreign Key Constraints** — Maintain referential integrity

---

## 🛠️ Technologies Used

| Tool | Purpose |
|------|---------|
| **MySQL** | Primary relational database |
| **SQL** | Schema design, queries, procedures |
| **Python 3** | Application interface / scripting |
| **MySQL Connector** | Python-MySQL integration |
| **ERD Tool** | Database design and visualization |
| **Jupyter Notebook** | Development and testing |

---

## 📁 Project Structure (Planned)

```
school-management-system/
│
├── schema/
│   ├── create_tables.sql          # DDL: table creation
│   ├── relationships.sql          # Foreign keys and constraints
│   └── sample_data.sql            # Test/seed data
│
├── queries/
│   ├── student_reports.sql        # Student academic reports
│   ├── enrollment_queries.sql     # Enrollment management
│   └── grade_analytics.sql        # Grade and GPA analytics
│
├── procedures/
│   ├── calculate_gpa.sql          # Stored procedure: GPA
│   └── generate_transcript.sql    # Stored procedure: transcript
│
├── python/
│   ├── db_connection.py           # Database connector
│   ├── student_management.py      # Student CRUD operations
│   └── report_generator.py        # Report generation
│
└── README.md
```

---

## 📌 Sample SQL Queries (Preview)

```sql
-- Get student GPA for a semester
SELECT s.first_name, s.last_name,
       AVG(g.gpa_points) AS semester_gpa
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
WHERE e.semester = 'Semester 1' AND e.year = 2025
GROUP BY s.student_id;

-- Top 5 students by GPA
SELECT s.first_name, s.last_name, ROUND(AVG(g.gpa_points), 2) AS gpa
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY s.student_id
ORDER BY gpa DESC
LIMIT 5;
```

---

## 🗓️ Development Timeline

| Phase | Target | Status |
|-------|--------|--------|
| Database Schema Design | 2025 | 🔄 In Progress |
| Core Tables & Relationships | 2025 | 🔄 In Progress |
| Sample Data Seeding | 2025 | ⏳ Planned |
| SQL Queries & Reports | 2025 | ⏳ Planned |
| Python Interface | 2025–2026 | ⏳ Planned |
| Full System Testing | 2026 | ⏳ Planned |

---

## 💡 What I'm Learning

- Relational database design and normalization theory
- Writing complex multi-table JOIN queries
- Creating stored procedures and triggers in MySQL
- Applying indexing strategies for query optimization
- Integrating Python with MySQL for application development

---

## 👤 Author

**Niem Vannara**
Data Science & Engineering Student — Royal University of Phnom Penh (RUPP), Gen 4
🔗 [GitHub](https://github.com/Vannara22)
