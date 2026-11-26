DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    employee_level INTEGER DEFAULT 1,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_phases (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    phase_name VARCHAR(100) NOT NULL,
    sequence_order INTEGER,
    duration_days INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_phases TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;

GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_phases TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
GRANT SELECT ON project_members TO report_generator;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 70000);
INSERT INTO projects (name, description, status) VALUES ('Alpha', 'Core System Upgrade', 'active');
INSERT INTO project_phases (project_id, phase_name, sequence_order) VALUES (1, 'Requirements', 1);
INSERT INTO project_tasks (phase_id, task_name, assigned_to) VALUES (1, 'Initial Analysis', 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_cap INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;

INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 90000);
INSERT INTO projects (name, status) VALUES ('Beta', 'on-hold');
INSERT INTO project_phases (project_id, phase_name, sequence_order) VALUES (1, 'Design', 2);
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Draft Diagrams');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Database Schema');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'UI Mockups');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'API Design');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Security Audit');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Load Testing');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Accessibility Check');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Integration Prep');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Compliance Review');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Documentation Update');
INSERT INTO project_tasks (phase_id, task_name) VALUES (2, 'Final Review');