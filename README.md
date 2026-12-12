# 🏥 Hospital Management Database – SQL Project

## 📌 Project Overview

The Hospital Management Database is a beginner-friendly SQL project
designed to understand relational database design, schema creation,
data integrity, and relationships between multiple tables.

This project represents a hospital management system that stores
information about hospitals, departments, doctors, patients, and
appointments.

It demonstrates how structured data can be organized and connected
using SQL and relational database concepts.

---

## 🎯 Project Objectives

- Understand database and schema creation.
- Learn how to create interconnected tables.
- Implement primary keys and foreign keys.
- Apply constraints to maintain data integrity.
- Understand one-to-many and many-to-many relationships.
- Insert and retrieve records using SQL.
- Practice SQL joins and aggregate functions.
- Understand real-world database design concepts.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| MySQL | Database management |
| SQL | Database creation and manipulation |
| MySQL Workbench | Writing and executing SQL queries |
| GitHub | Project documentation and version control |

---

## 📂 Repository Structure

```text
Hospital-Database-SQL/
│
├── Hospital_schema.sql    # Database and table creation
├── Hospital_data.sql      # Sample data insertion
└── README.md              # Project documentation
```

---

## 🗄️ Database Information

| Description | Details |
|-------------|---------|
| Database Name | hospital |
| Database Type | Relational Database |
| Total Tables | 5 |
| Total Records | 50 |
| Primary Keys | 5 |
| Foreign Keys | 4 |
| Database Engine | MySQL |

---

## 📊 Database Schema

The database consists of five interconnected tables.

| Table Name | Description | Records |
|------------|-------------|---------|
| hospitals | Stores hospital information | 10 |
| departments | Stores department information | 10 |
| doctors | Stores doctor details | 10 |
| patients | Stores patient information | 10 |
| appointment | Stores appointment details | 10 |
| **Total** | | **50** |

---

## 📐 Entity Relationship Diagram (ERD)

The following diagram represents the relationships between the
tables in the database.

```mermaid
erDiagram
    HOSPITALS ||--o{ DEPARTMENTS : has
    DEPARTMENTS o|--o{ DOCTORS : employs
    DOCTORS o|--o{ APPOINTMENT : attends
    PATIENTS o|--o{ APPOINTMENT : books

    HOSPITALS {
        INT hospital_id PK
        VARCHAR treats
        VARCHAR hospital_name
        VARCHAR hospital_location
    }

    DEPARTMENTS {
        INT department_id PK
        INT hospital_id FK
        VARCHAR dept_name
        VARCHAR dept_location
        INT floor_number
        VARCHAR dept_timing
    }

    DOCTORS {
        INT doctor_id PK
        INT hospital_id
        INT department_id FK
        VARCHAR doctor_name
        VARCHAR doctor_specilization
        DECIMAL salary
        DATE joining_date
    }

    PATIENTS {
        INT patient_id PK
        VARCHAR patient_name
        VARCHAR gender
        DATE dob
        VARCHAR city
        INT phone UK
    }

    APPOINTMENT {
        INT appointment_id PK
        DATETIME appointment_date
        INT doctor_id FK
        INT patient_id FK
        VARCHAR status_
    }
```

### Key Abbreviations

- **PK** – Primary Key
- **FK** – Foreign Key
- **UK** – Unique Key

---

## 📋 Table Descriptions

### 1. Hospitals

Stores information about hospitals, their locations, and the
types of treatment they provide.

| Column Name | Data Type | Constraint | Description |
|-------------|-----------|------------|-------------|
| hospital_id | INT | PRIMARY KEY | Unique hospital identifier |
| treats | VARCHAR(100) | NOT NULL | Type of treatment |
| hospital_name | VARCHAR(50) | NOT NULL | Name of the hospital |
| hospital_location | VARCHAR(100) | NOT NULL | Hospital location |

### 2. Departments

Stores information about departments operating within hospitals.

| Column Name | Data Type | Constraint | Description |
|-------------|-----------|------------|-------------|
| department_id | INT | PRIMARY KEY | Unique department identifier |
| hospital_id | INT | FOREIGN KEY, NOT NULL | Associated hospital |
| dept_name | VARCHAR(100) | NOT NULL | Department name |
| dept_location | VARCHAR(100) | — | Department location |
| floor_number | INT | NOT NULL | Department floor |
| dept_timing | VARCHAR(100) | — | Working hours |

### 3. Doctors

Stores professional and employment information about doctors.

| Column Name | Data Type | Constraint | Description |
|-------------|-----------|------------|-------------|
| doctor_id | INT | PRIMARY KEY | Unique doctor identifier |
| hospital_id | INT | — | Hospital identifier |
| department_id | INT | FOREIGN KEY | Associated department |
| doctor_name | VARCHAR(100) | NOT NULL | Doctor's name |
| doctor_specilization | VARCHAR(100) | NOT NULL | Area of specialization |
| salary | DECIMAL(10,2) | CHECK | Doctor's salary |
| joining_date | DATE | — | Date of joining |

### 4. Patients

Stores personal and contact information about patients.

| Column Name | Data Type | Constraint | Description |
|-------------|-----------|------------|-------------|
| patient_id | INT | PRIMARY KEY | Unique patient identifier |
| patient_name | VARCHAR(100) | NOT NULL | Patient's name |
| gender | VARCHAR(20) | CHECK | Patient's gender |
| dob | DATE | NOT NULL | Date of birth |
| city | VARCHAR(100) | — | Patient's city |
| phone | INT | UNIQUE | Contact number |

### 5. Appointment

Stores appointment information and connects patients with doctors.

| Column Name | Data Type | Constraint | Description |
|-------------|-----------|------------|-------------|
| appointment_id | INT | PRIMARY KEY | Unique appointment identifier |
| appointment_date | DATETIME | — | Appointment date and time |
| doctor_id | INT | FOREIGN KEY | Associated doctor |
| patient_id | INT | FOREIGN KEY | Associated patient |
| status_ | VARCHAR(50) | CHECK | Appointment status |

---

## 🔗 Relationships Between Tables

| Parent Table | Child Table | Relationship |
|--------------|-------------|--------------|
| hospitals | departments | One-to-Many |
| departments | doctors | One-to-Many |
| doctors | appointment | One-to-Many |
| patients | appointment | One-to-Many |
| doctors | patients | Many-to-Many through appointment |

### Understanding the Relationships

- One hospital can have multiple departments.
- One department can have multiple doctors.
- One doctor can attend multiple appointments.
- One patient can book multiple appointments.
- A patient can consult multiple doctors through appointments.
- A doctor can consult multiple patients through appointments.

The `appointment` table acts as a bridge between doctors and
patients.

The current schema allows a doctor's department and an
appointment's doctor or patient references to be NULL.

---

## 🔐 Constraints Implemented

Constraints help maintain the accuracy, consistency, and
integrity of data.

| Constraint | Purpose |
|------------|---------|
| PRIMARY KEY | Uniquely identifies each record |
| FOREIGN KEY | Establishes relationships between tables |
| NOT NULL | Prevents missing values |
| UNIQUE | Prevents duplicate non-NULL values |
| CHECK | Validates values against specified conditions |

### Salary Validation

Ensures that a supplied salary is greater than zero.

```sql
CHECK (salary > 0)
```

### Gender Validation

Restricts supplied gender values to the defined categories.

```sql
CHECK (gender IN ('male', 'female', 'other'))
```

### Appointment Status Validation

Restricts appointment status to three possible values.

```sql
CHECK (status_ IN ('Scheduled', 'Completed', 'Cancelled'))
```

---

## 🚀 How to Run This Project

### Prerequisites

- MySQL Server 8.0.16 or later
- MySQL Workbench or another MySQL client
- Basic understanding of SQL

### Step 1: Download the Repository

Download the repository as a ZIP file or clone it using Git.

### Step 2: Create the Database

Open MySQL Workbench and execute the following file.

```text
Hospital_schema.sql
```

This creates the hospital database, tables, and constraints.

> [!WARNING]
> The original schema contains `DROP DATABASE IF EXISTS hospital;`.
> Executing it will permanently delete any existing database
> named hospital. Use a practice environment.

### Step 3: Insert Sample Data

Execute the following file after creating the schema.

```text
Hospital_data.sql
```

This inserts 50 sample records across five tables.
Run this file only once to avoid duplicate primary key errors.

### Step 4: Select the Database

```sql
USE hospital;
```

### Step 5: Verify the Tables

```sql
SHOW TABLES;
```

### Expected Output

| Tables_in_hospital |
|--------------------|
| appointment |
| departments |
| doctors |
| hospitals |
| patients |

### Step 6: Verify the Inserted Data

```sql
SELECT * FROM hospitals;
SELECT * FROM departments;
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM appointment;
```

---

## 💻 Sample SQL Queries

### 1. Retrieve All Hospitals

```sql
SELECT *
FROM hospitals;
```

### 2. Find Doctors Earning More Than 100000

```sql
SELECT doctor_name, salary
FROM doctors
WHERE salary > 100000
ORDER BY salary DESC;
```

### 3. Find Hospitals Providing Cancer Treatment

```sql
SELECT hospital_name, hospital_location
FROM hospitals
WHERE treats = 'Cancer';
```

### 4. Display Doctors Along With Their Departments

```sql
SELECT
    d.doctor_name,
    d.doctor_specilization,
    dep.dept_name
FROM doctors AS d
INNER JOIN departments AS dep
    ON d.department_id = dep.department_id;
```

### 5. Retrieve Complete Appointment Details

```sql
SELECT
    a.appointment_id,
    p.patient_name,
    d.doctor_name,
    dep.dept_name,
    h.hospital_name,
    a.appointment_date,
    a.status_
FROM appointment AS a
INNER JOIN patients AS p
    ON a.patient_id = p.patient_id
INNER JOIN doctors AS d
    ON a.doctor_id = d.doctor_id
INNER JOIN departments AS dep
    ON d.department_id = dep.department_id
INNER JOIN hospitals AS h
    ON dep.hospital_id = h.hospital_id
ORDER BY a.appointment_date;
```

This query combines all five tables to display appointment
information in a single result.

### 6. Count Appointments by Status

```sql
SELECT
    status_,
    COUNT(*) AS total_appointments
FROM appointment
GROUP BY status_
ORDER BY total_appointments DESC;
```

#### Expected Output

| Status | Total Appointments |
|--------|-------------------|
| Scheduled | 7 |
| Cancelled | 2 |
| Completed | 1 |

### 7. Find the Highest-Paid Doctor

```sql
SELECT doctor_name, salary
FROM doctors
WHERE salary = (
    SELECT MAX(salary)
    FROM doctors
);
```

#### Expected Output

| Doctor Name | Salary |
|-------------|--------|
| sagar | 120000.00 |

### 8. Find Doctors With No Appointments

```sql
SELECT
    d.doctor_id,
    d.doctor_name
FROM doctors AS d
LEFT JOIN appointment AS a
    ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL
ORDER BY d.doctor_id;
```

#### Expected Output

| Doctor ID | Doctor Name |
|-----------|-------------|
| 23 | darshan |
| 24 | nikunj |
| 27 | rihana |
| 30 | sam |

---

## 📈 Sample Data Insights

Based on the records available in the database, the following
insights can be obtained.

| Metric | Result |
|--------|--------|
| Total Hospitals | 10 |
| Total Departments | 10 |
| Total Doctors | 10 |
| Total Patients | 10 |
| Total Appointments | 10 |
| Scheduled Appointments | 7 |
| Completed Appointments | 1 |
| Cancelled Appointments | 2 |
| Highest Doctor Salary | 120,000 |
| Lowest Doctor Salary | 90,000 |
| Doctors Without Appointments | 4 |
| Most Booked Doctor | Elon |
| Maximum Appointments for One Doctor | 4 |

---

## 📚 SQL Concepts Covered

### Data Definition Language (DDL)

- CREATE DATABASE
- DROP DATABASE
- CREATE TABLE

### Data Manipulation Language (DML)

- INSERT INTO

### Data Query Language (DQL)

- SELECT
- WHERE
- ORDER BY
- GROUP BY

### SQL Joins

- INNER JOIN
- LEFT JOIN

### Aggregate Functions

- COUNT()
- MAX()

### Database Design Concepts

- Relational database design
- Schema creation
- Entity relationship diagrams
- Primary keys
- Foreign keys
- Referential integrity
- Data validation
- Table relationships
- Subqueries

---

## 🔍 Current Limitations and Improvements

As this project is part of my SQL learning journey, there are
several opportunities to improve the database design.

- Review `hospital_id` in the doctors table and enforce
  consistency with the doctor's department.
- Change the phone number data type from INT to VARCHAR to
  preserve leading zeros and support country codes.
- Correct `doctor_specilization` to `doctor_specialization`.
- Rename `status_` to `appointment_status` for better readability.
- Make appointment doctor and patient IDs mandatory.
- Prevent duplicate appointment bookings for the same doctor
  at the same time.
- Standardize date formats and text capitalization.
- Use single quotes for SQL string values.
- Add indexes for frequently searched columns where useful.

---

## 🔮 Future Enhancements

The database can be expanded by introducing additional tables
and SQL functionality.

- Patient medical history
- Hospital billing system
- Medicine inventory
- Doctor availability
- Patient admission and discharge
- Room and bed management
- Laboratory reports
- Prescription management
- Stored procedures
- Views and triggers
- Database normalization
- Advanced analytical queries

---

## 🧠 Key Learnings

Through this project, I learned how to:

- Design a relational database from scratch.
- Identify entities and their attributes.
- Establish relationships between multiple tables.
- Choose appropriate SQL data types.
- Implement constraints for data validation.
- Maintain referential integrity.
- Insert structured data into related tables.
- Retrieve meaningful information using SQL queries.
- Identify opportunities to improve database design.

---

## 📝 Conclusion

This project is part of my journey toward learning SQL and
database management.

By creating a hospital management database, I explored how
real-world information can be structured, connected, stored,
and retrieved using relational database concepts.

The project provides a foundation for further learning in SQL,
database development, and data analytics.

---

## ⚠️ Disclaimer

This project is intended for educational and practice purposes.
The sample records should be treated as demonstration data.
The database is not designed for production healthcare use.

---

## 👨‍💻 Author

**Darshan Girishkumar Patel**

Aspiring Data Analyst | SQL Learner

- GitHub: [https://github.com/capitalistic27-code]
- LinkedIn: [www.linkedin.com/in/darshan-patel-03a357422]

---

⭐ If you found this project helpful, consider giving this
repository a star.
