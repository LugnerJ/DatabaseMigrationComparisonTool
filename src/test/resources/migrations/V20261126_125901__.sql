DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    record_id INTEGER,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Chicago', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Austin', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Seattle', 400000);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-10', 1, 85000, 'Backend Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2019-06-22', 2, 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-08-01', 3, 70000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-12', 5, 80000, 'Ops Manager');

INSERT INTO projects (project_name, status, priority_level, budget_allocated) VALUES ('Cloud Migration', 'In Progress', 1, 150000);
INSERT INTO projects (project_name, status, priority_level, budget_allocated) VALUES ('New Website', 'Planning', 2, 50000);
INSERT INTO projects (project_name, status, priority_level, budget_allocated) VALUES ('Data Pipeline', 'Active', 1, 100000);
INSERT INTO projects (project_name, status, priority_level, budget_allocated) VALUES ('Employee Portal', 'Completed', 3, 30000);
INSERT INTO projects (project_name, status, priority_level, budget_allocated) VALUES ('Security Audit', 'Active', 1, 75000);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_score, priority) VALUES (1, 'Initial Analysis', 1, '2024-02-01', 20, 5, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_score, priority) VALUES (1, 'Refactoring', 2, '2024-03-01', 40, 8, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_score, priority) VALUES (2, 'Design Mockups', 3, '2024-02-15', 30, 4, 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_score, priority) VALUES (3, 'Setup ETL', 1, '2024-04-01', 50, 9, 'Critical');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, difficulty_score, priority) VALUES (5, 'Firewall Setup', 5, '2024-05-01', 15, 7, 'High');