# 🗂️ Employee Productivity & Performance Analysis

### **SQL Project | MySQL | Analytics | HR Data System**

This project showcases a complete **database-driven employee analytics system** designed to help organizations track performance, productivity, and operational efficiency.

It is fully built using **SQL + MySQL**, with real-world datasets covering employees, attendance, tasks, and performance ratings.

---

## 🔹 **Project Highlights**

In this project, I designed and implemented a complete SQL-based solution that tracks:

* ✅ **Employee Details** (HR records: department, designation, salary, joining date)
* ✅ **Task Assignments & Completion Time** (status, hours taken, progress)
* ✅ **Attendance Monitoring** (present, absent, late tracking)
* ✅ **Monthly Performance Ratings** (completed tasks, late submissions, productivity score)

This gives end-to-end visibility into employee behavior, workload distribution, and efficiency.

---

## 🔍 **Insights Generated**

Using SQL joins, aggregations, and analytical queries, the project produces:

* ⭐ **Top 5 Performers by Rating**
* 💰📊 **Salary vs Performance Correlation**
* 📈 **Department-wise Productivity Trends**
* 🚦 **Absenteeism & Punctuality Analysis**
* ✅⏳❌ **Task Status Distribution (Completed / In Progress / Pending)**

These insights help identify top talent, improvement areas, and department-level performance gaps.

---

## 🛠️ **Tech Stack**

| Component | Technology                           |
| --------- | ------------------------------------ |
| Database  | **MySQL**                            |
| Language  | **SQL (DDL, DML, Joins, Analytics)** |
| Tools     | MySQL Workbench / XAMPP / phpMyAdmin |

---

## 📁 **Database Structure**

The project contains 4 core tables:

### **1. employees**

Stores basic HR data

```sql
emp_id (PK), name, department, designation, joining_date, salary
```

### **2. tasks**

Tracks work done by each employee

```sql
task_id (PK), emp_id (FK), task_name, start_date, end_date, status, hours_taken
```

### **3. attendance**

Daily presence monitoring

```sql
att_id (PK), emp_id (FK), date, status (Present / Absent / Late)
```

### **4. performance**

Monthly employee rating

```sql
perf_id (PK), emp_id (FK), month, completed_tasks, late_submissions, rating
```

---

## 🧩 **ERD (Entity Relationship Diagram)**

```
employees (1) ----- (M) tasks
employees (1) ----- (M) attendance
employees (1) ----- (M) performance
```

---

## 📊 **Key SQL Queries Included**

### ✔ 1. Top 5 Performers

```sql
SELECT e.name, e.department, p.rating
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
ORDER BY p.rating DESC
LIMIT 5;
```

### ✔ 2. Salary vs Performance

(Example analytical query)

```sql
SELECT e.name, e.salary, p.rating
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
ORDER BY salary DESC;
```

### ✔ 3. Department-wise Productivity

```sql
SELECT e.department, AVG(p.rating) AS avg_rating
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
GROUP BY e.department;
```

### ✔ 4. Absenteeism Analysis

```sql
SELECT e.name, COUNT(a.status) AS absent_days
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
WHERE a.status = 'Absent'
GROUP BY e.name
ORDER BY absent_days DESC;
```

### ✔ 5. Task Status Distribution

```sql
SELECT status, COUNT(*) AS total_tasks
FROM tasks
GROUP BY status;
```

---

## ▶️ **How to Run the Project**

1. Open **MySQL Workbench / phpMyAdmin**
2. Import or copy the SQL script
3. Run the script to create:

   * Database
   * All tables
   * Insert sample data
   * Analysis queries
4. Execute analytical queries to view insights

---

## 🎯 **Project Purpose**

To demonstrate strong SQL skills in:

* Database design & modeling
* Analytics using SQL queries
* Employee performance tracking
* HR & productivity insights
* Real-world relational database operations

---

## ⭐ **If you like this project**

Please ⭐ **star** the repository and share your feedback!
