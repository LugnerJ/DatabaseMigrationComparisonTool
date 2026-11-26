DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_read_only;
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code VARCHAR(10) UNIQUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER
);
CREATE TABLE salary_history (
    salary_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    amount NUMERIC(15, 2),
    effective_date DATE,
    change_reason VARCHAR(255)
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG');
INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (2, 'Human Resources', 'Building B', 100000.00, 'HR');
INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (3, 'Marketing', 'Building C', 250000.00, 'MKT');
INSERT INTO projects (project_id, title, status, budget_allocated) VALUES (101, 'Migration V1', 'ACTIVE', 50000.00);
INSERT INTO projects (project_id, title, status, budget_allocated) VALUES (102, 'System Cleanup', 'PLANNING', 25000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 1, 'DevOps Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', 2, 'HR Manager');
INSERT INTO employee_tasks (task_id, emp_id, title, complexity_level) VALUES (1, 1, 'DB Schema Design', 5);
INSERT INTO employee_tasks (task_id, emp_id, title, complexity_level) VALUES (2, 1, 'API Documentation', 3);
INSERT INTO employee_tasks (task_id, emp_id, title, complexity_level) VALUES (3, 2, 'CI/CD Pipeline Setup', 4);
INSERT INTO employee_tasks (task_id, emp_id, title, complexity_level) VALUES (4, 3, 'Recruitment Process', 2);
INSERT INTO salary_history (salary_id, emp_id, amount, effective_date) VALUES (1, 1, 85000.00, '2023-01-01');
INSERT INTO salary_history (salary_id, emp_id, amount, effective_date) VALUES (2, 2, 90000.00, '2023-01-01');
INSERT INTO salary_history (salary_id, emp_id, amount, effective_date) VALUES (3, 3, 75000.00, '2023-01-01');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (1, 'departments', 'INSERT', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (2, 'employees', 'INSERT', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (3, 'salary_history', 'INSERT', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (4, 'employees', 'UPDATE', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (5, 'employee_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (6, 'project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (7, 'projects', 'INSERT', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (8, 'departments', 'UPDATE', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (9, 'employees', 'DELETE', 'admin');
INSERT INTO audit_logs (log_id, table_name, action_type, user_performed) VALUES (10, 'salary_history', 'UPDATE', 'admin');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project) VALUES (2, 101, 2, 'Support');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project) VALUES (3, 102, 3, 'Coordinator');