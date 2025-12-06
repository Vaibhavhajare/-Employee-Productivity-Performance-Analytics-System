-- ============================================================
-- 1. Create Database
-- ============================================================
CREATE DATABASE employee_productivity;
USE employee_productivity;

-- ============================================================
-- 2. Employees Table
-- ============================================================
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    designation VARCHAR(50),
    joining_date DATE,
    salary DECIMAL(10,2)
);

-- Insert Employees
INSERT INTO employees (name, department, designation, joining_date, salary) VALUES
('Alice Johnson', 'IT', 'Developer', '2022-06-10', 65000),
('Bob Smith', 'HR', 'HR Manager', '2021-03-12', 70000),
('Charlie Brown', 'IT', 'Tester', '2023-01-05', 50000),
('David Lee', 'Finance', 'Accountant', '2020-07-01', 55000),
('Eve Carter', 'IT', 'Developer', '2021-11-22', 62000),
('Frank Martin', 'Finance', 'Analyst', '2022-04-18', 58000),
('Grace Wong', 'HR', 'Recruiter', '2023-02-10', 48000),
('Henry Ford', 'IT', 'Team Lead', '2019-05-15', 85000),
('Isabella White', 'Finance', 'Manager', '2018-09-20', 92000),
('Jack Wilson', 'IT', 'Intern', '2023-07-01', 20000),
('Karen Adams', 'Finance', 'Clerk', '2022-03-01', 35000),
('Leo Turner', 'IT', 'Developer', '2021-09-18', 60000),
('Mia Scott', 'HR', 'Coordinator', '2020-10-05', 52000),
('Noah Evans', 'IT', 'Tester', '2023-02-01', 48000),
('Olivia Brown', 'Finance', 'Analyst', '2021-07-15', 59000),
('Peter Davis', 'IT', 'Developer', '2020-08-20', 61000),
('Quinn Hall', 'HR', 'HR Executive', '2022-11-12', 46000),
('Ryan Clark', 'Finance', 'Assistant Manager', '2019-06-25', 72000),
('Sophia Moore', 'IT', 'System Admin', '2020-12-14', 64000),
('Tom Harris', 'Finance', 'Intern', '2023-08-01', 20000);

-- ============================================================
-- 3. Tasks Table
-- ============================================================
CREATE TABLE tasks (
    task_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    task_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status ENUM('Pending', 'Completed', 'In Progress'),
    hours_taken INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- Insert Tasks
INSERT INTO tasks (emp_id, task_name, start_date, end_date, status, hours_taken) VALUES
(1, 'Website Development', '2023-08-01', '2023-08-15', 'Completed', 80),
(1, 'API Integration', '2023-09-01', '2023-09-07', 'Completed', 40),
(1, 'Database Optimization', '2023-09-10', '2023-09-20', 'Completed', 50),
(2, 'Recruitment Drive', '2023-08-05', '2023-08-20', 'Completed', 60),
(2, 'Employee Onboarding', '2023-09-01', '2023-09-15', 'Completed', 55),
(3, 'Testing Module A', '2023-08-10', '2023-08-25', 'Completed', 50),
(3, 'Bug Testing - App', '2023-09-05', '2023-09-14', 'Completed', 45),
(4, 'Balance Sheet', '2023-08-01', '2023-08-30', 'In Progress', 70),
(4, 'Tax Filing', '2023-09-01', '2023-09-30', 'Pending', NULL),
(5, 'Bug Fixing', '2023-09-01', '2023-09-10', 'Completed', 30),
(5, 'Feature Upgrade', '2023-09-12', '2023-09-22', 'Completed', 48),
(6, 'Financial Analysis Q3', '2023-08-15', '2023-09-05', 'Completed', 72),
(7, 'Campus Hiring', '2023-08-01', '2023-08-15', 'Completed', 50),
(8, 'Project Leadership', '2023-08-01', '2023-09-15', 'In Progress', 120),
(9, 'Budget Planning', '2023-09-01', '2023-09-25', 'Completed', 90),
(10, 'UI Testing', '2023-09-05', '2023-09-12', 'Completed', 20),
(11, 'Invoice Checking', '2023-09-01', '2023-09-10', 'Completed', 25),
(12, 'Backend Development', '2023-09-01', '2023-09-20', 'Completed', 75),
(13, 'HR Policies Draft', '2023-08-20', '2023-09-05', 'Completed', 40),
(14, 'Automation Testing', '2023-09-01', '2023-09-12', 'Completed', 55),
(15, 'Financial Risk Report', '2023-08-15', '2023-09-15', 'Completed', 95),
(16, 'Code Review', '2023-09-01', '2023-09-05', 'Completed', 15),
(17, 'Hiring Campaign', '2023-09-01', '2023-09-18', 'Completed', 60),
(18, 'Profit Analysis', '2023-09-01', '2023-09-20', 'In Progress', 85),
(19, 'Server Maintenance', '2023-09-10', '2023-09-15', 'Completed', 30),
(20, 'Excel Data Entry', '2023-09-01', '2023-09-03', 'Completed', 12);

-- ============================================================
-- 4. Attendance Table
-- ============================================================
CREATE TABLE attendance (
    att_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    date DATE,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- Insert Attendance (few days data for each employee)
INSERT INTO attendance (emp_id, date, status) VALUES
(1, '2023-09-01', 'Present'),
(1, '2023-09-02', 'Late'),
(1, '2023-09-03', 'Present'),
(2, '2023-09-01', 'Absent'),
(2, '2023-09-02', 'Present'),
(2, '2023-09-03', 'Present'),
(3, '2023-09-01', 'Present'),
(3, '2023-09-02', 'Present'),
(3, '2023-09-03', 'Absent'),
(4, '2023-09-01', 'Present'),
(4, '2023-09-02', 'Present'),
(5, '2023-09-01', 'Late'),
(5, '2023-09-02', 'Present'),
(6, '2023-09-01', 'Present'),
(6, '2023-09-02', 'Present'),
(7, '2023-09-01', 'Absent'),
(7, '2023-09-02', 'Present'),
(8, '2023-09-01', 'Present'),
(8, '2023-09-02', 'Present'),
(9, '2023-09-01', 'Late'),
(9, '2023-09-02', 'Present'),
(10, '2023-09-01', 'Present'),
(10, '2023-09-02', 'Absent'),
(11, '2023-09-01', 'Present'),
(12, '2023-09-01', 'Present'),
(13, '2023-09-01', 'Absent'),
(14, '2023-09-01', 'Present'),
(15, '2023-09-01', 'Present'),
(16, '2023-09-01', 'Late'),
(17, '2023-09-01', 'Present'),
(18, '2023-09-01', 'Absent'),
(19, '2023-09-01', 'Present'),
(20, '2023-09-01', 'Present');

-- ============================================================
-- 5. Performance Table
-- ============================================================
CREATE TABLE performance (
    perf_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    month VARCHAR(20),
    completed_tasks INT,
    late_submissions INT,
    rating DECIMAL(3,2),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- Insert Performance Data
INSERT INTO performance (emp_id, month, completed_tasks, late_submissions, rating) VALUES
(1, 'September', 5, 1, 4.5),
(2, 'September', 3, 2, 3.8),
(3, 'September', 4, 0, 4.7),
(4, 'September', 2, 3, 3.5),
(5, 'September', 6, 0, 4.9),
(6, 'September', 3, 1, 4.0),
(7, 'September', 2, 2, 3.6),
(8, 'September', 4, 1, 4.2),
(9, 'September', 5, 0, 4.8),
(10, 'September', 1, 1, 3.0),
(11, 'September', 2, 1, 3.5),
(12, 'September', 4, 1, 4.1),
(13, 'September', 3, 2, 3.7),
(14, 'September', 5, 0, 4.6),
(15, 'September', 4, 0, 4.4),
(16, 'September', 6, 1, 4.3),
(17, 'September', 2, 3, 3.4),
(18, 'September', 5, 2, 4.0),
(19, 'September', 3, 0, 4.2),
(20, 'September', 1, 0, 3.2);


-- ============================================================
-- 6. Analytics Queries
-- ============================================================

-- Top 5 Performers
SELECT e.name, e.department, p.rating
FROM employees e
JOIN performance p ON e.emp_id = p.emp_id
ORDER BY p.rating DESC
LIMIT 5;