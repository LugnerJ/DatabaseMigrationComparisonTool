DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INT,
    deadline TIMESTAMP
);
CREATE TABLE task_history (
    history_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_status VARCHAR(50),
    new_status VARCHAR(50)
);
CREATE TABLE work_logs (
    log_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_id INT REFERENCES tasks(task_id),
    hours_worked INT,
    log_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_name VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE ON work_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON tasks TO auditor;
GRANT SELECT ON task_history TO auditor;
GRANT SELECT ON work_logs TO auditor;
GRANT SELECT ON project_assignments TO auditor;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO projects (project_id, title, start_date, end_date, status, manager_id) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'ACTIVE', 101);
INSERT INTO tasks (task_id, project_id, title, priority, deadline) VALUES (500, 50, 'Setup Server', 1, '2023-06-01 12:00:00');
INSERT INTO task_history (history_id, task_id, old_status, new_status) VALUES (1, 500, 'PENDING', 'IN_PROGRESS');
INSERT INTO work_logs (log_id, emp_id, task_id, hours_worked, log_date) VALUES (1000, 102, 500, 8, '2023-02-10');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name) VALUES (5000, 102, 50, 'Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE work_logs ADD COLUMN overtime_hours INT;
ALTER TABLE work_logs ADD COLUMN location_tracked VARCHAR(255);
ALTER TABLE work_logs ADD COLUMN task_summary TEXT;
ALTER TABLE work_logs ADD COLUMN approved_by_manager_id INT;
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN established_year INT;
ALTER TABLE departments ADD COLUMN office_floor_number INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_history ADD COLUMN changed_by_user_id INT;
ALTER TABLE task_history ADD COLUMN comment TEXT;
ALTER TABLE task_history ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN bonus_potential NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;