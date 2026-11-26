DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    office_location VARCHAR(100),
    department_code VARCHAR(10) UNIQUE,
    description TEXT,
    headcount_limit INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    personal_email VARCHAR(255),
    tax_id_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    budget_allocated INTEGER,
    project_code VARCHAR(20) UNIQUE,
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority_level INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    complexity_score INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    tags VARCHAR(255)
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    work_date DATE,
    duration_minutes INTEGER,
    notes TEXT,
    entry_type VARCHAR(50),
    approved_by INTEGER REFERENCES employees(id),
    verification_code VARCHAR(50),
    is_remote BOOLEAN DEFAULT FALSE,
    submitted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    allocation_percentage INTEGER,
    joined_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    assignment_type VARCHAR(50),
    security_clearance_level INTEGER,
    performance_rating INTEGER,
    reporting_line_manager_id INTEGER
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by_user VARCHAR(100),
    event_timestamp TIMESTAMP,
    ip_address VARCHAR(45),
    details TEXT,
    severity_level INTEGER,
    affected_rows INTEGER,
    error_code VARCHAR(20),
    is_resolved BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO departments (name, budget, department_code) VALUES ('Engineering', 500000.00, 'ENG01');
INSERT INTO departments (name, budget, department_code) VALUES ('Marketing', 200000.00, 'MKT01');
INSERT INTO departments (name, budget, department_code) VALUES ('Sales', 150000.00, 'SAL01');
INSERT INTO departments (name, budget, department_code) VALUES ('Human Resources', 80000.00, 'HR01');
INSERT INTO departments (name, budget, department_code) VALUES ('Product', 300000.00, 'PRD01');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2019-03-22', 72000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', '2021-07-10', 65000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Prince', 'diana.prince@corp.com', '2018-11-05', 95000, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Eve', 'Adams', 'eve.adams@corp.com', '2022-02-01', 55000, 4);

INSERT INTO projects (title, project_code, status, department_id) VALUES ('Alpha System', 'P001', 'Active', 1);
INSERT INTO projects (title, project_code, status, department_id) VALUES ('Beta Release', 'P002', 'Planned', 5);
INSERT INTO projects (title, project_code, status, department_id) VALUES ('Gamma Campaign', 'P003', 'Active', 2);

INSERT INTO tasks (project_id, title, priority_level) VALUES (1, 'Database Schema Design', 1);
INSERT INTO tasks (project_id, title, priority_level) VALUES (1, 'API Integration', 2);
INSERT INTO tasks (project_id, title, priority_level) VALUES (3, 'SEO Audit', 1);
INSERT INTO tasks (project_id, title, priority_level) VALUES (2, 'User Testing', 3);
INSERT INTO tasks (project_id, title, priority_level) VALUES (2, 'Frontend UI', 2);

INSERT INTO time_entries (task_id, employee_id, work_date, duration_minutes) VALUES (1, 1, '2023-10-01', 480);
INSERT INTO time_entries (task_id, employee_id, work_date, duration_minutes) VALUES (1, 2, '2023-10-01', 420);
INSERT INTO time_entries (task_id, employee_id, work_date, duration_minutes) VALUES (3, 3, '2023-10-02', 360);
INSERT INTO time_entries (task_id, employee_id, work_date, duration_minutes) VALUES (5, 4, '2023-10-03', 500);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 5, 'HR Liaison');

INSERT INTO audit_logs (event_name, table_name, severity_level) VALUES ('User Creation', 'employees', 1);
INSERT INTO audit_logs (event_name, table_name, severity_level) VALUES ('Project Assignment', 'project_assignments', 2);
INSERT INTO audit_logs (event_name, table_name, severity_level) VALUES ('Time Entry Approval', 'time_entries', 3);
INSERT INTO audit_logs (event_name, table_name, severity_level) VALUES ('Department Change', 'departments', 1);
INSERT INTO audit_logs (event_name, table_name, severity_level) VALUES ('Salary Update', 'employees', 3);