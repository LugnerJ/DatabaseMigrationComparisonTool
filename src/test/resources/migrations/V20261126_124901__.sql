DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES department_projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES department_projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT,
    reviewer_name VARCHAR(200)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE department_projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN head_id INTEGER;
ALTER TABLE department_projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE department_projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON department_projects TO auditor;
GRANT SELECT ON project_tasks TO auditor;
GRANT SELECT ON project_assignments TO auditor;
GRANT SELECT ON employee_performance TO auditor;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO department_projects (department_id, project_name, start_date, priority) VALUES (1, 'Database Migration', '2023-01-01', 1);
INSERT INTO department_projects (department_id, project_name, start_date, priority) VALUES (1, 'API Integration', '2023-02-15', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Schema Design', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Data Mapping', 2, 'Pending');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Analyst', 120);
INSERT INTO employee_performance (employee_id, review_date, rating, feedback) VALUES (1, '2023-12-01', 5, 'Excellent performance on database migration');
INSERT INTO audit_logs (action_type, performed_by, table_affected) VALUES ('CREATE', 'admin', 'departments');
INSERT INTO audit_logs (action_type, performed_by, table_affected) VALUES ('INSERT', 'hr_admin', 'employees');