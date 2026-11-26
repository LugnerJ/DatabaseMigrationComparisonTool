DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    joined_at DATE,
    UNIQUE(project_id, employee_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    hours_allocated NUMERIC(5, 2)
);
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user;
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-01', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-06-15', 85000.00);
INSERT INTO departments (department_name, manager_id, budget, location) VALUES ('Engineering', 1, 500000.00, 'Building A');
INSERT INTO projects (project_name, start_date, end_date, department_id, status, priority, budget_allocated) VALUES ('Migration Phase 1', '2023-01-01', '2023-12-31', 1, 'In Progress', 1, 100000.00);
INSERT INTO project_members (project_id, employee_id, role_assigned, joined_at) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date, description) VALUES (1, 'Database Schema Setup', '2023-03-31', 'Complete initial database migration structures');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, status) VALUES (1, 2, 'Write SQL scripts', 40, 'Open');
INSERT INTO project_assignments (task_id, employee_id, start_date, hours_allocated) VALUES (1, 2, '2023-02-01', 40.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.johnson@company.com', '2022-03-10', 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.brown@company.com', '2022-04-12', 78000.00);
INSERT INTO departments (department_name, manager_id, budget, location) VALUES ('Operations', 2, 300000.00, 'Building B');
INSERT INTO projects (project_name, start_date, end_date, department_id, status, priority, budget_allocated) VALUES ('Infrastructure Audit', '2023-05-01', '2023-09-01', 2, 'Planning', 2, 50000.00);
INSERT INTO project_members (project_id, employee_id, role_assigned, joined_at) VALUES (2, 3, 'Auditor', '2023-05-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date, description) VALUES (2, 'Initial Assessment', '2023-06-01', 'Assess existing server hardware');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, status) VALUES (2, 4, 'Run diagnostics', 20, 'Open');
INSERT INTO project_assignments (task_id, employee_id, start_date, hours_allocated) VALUES (2, 4, '2023-05-10', 20.00);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;