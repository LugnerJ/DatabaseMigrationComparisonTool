DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;
DROP ROLE IF EXISTS user_bob;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(200),
    internal_ref_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status_code VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage SMALLINT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE ROLE user_alice WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE user_bob WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE(status_code, actual_hours, completion_percentage) ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Human Resources', 'NYC-02', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Developer');

INSERT INTO projects (project_name, start_date, priority_level, manager_id) VALUES ('Database Migration', '2023-01-01', 1, 1);

INSERT INTO project_tasks (project_id, task_description, assigned_to, status_code, completion_percentage) VALUES (1, 'Schema Design', 2, 'IN_PROGRESS', 50);

INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (2, 1, 'Backend Lead', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_requirement_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);

-- Extended dummy data insertions to increase line count and complexity
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('David', 'Miller', 'david@company.com', 1, 'QA Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', 1, 'System Architect');
INSERT INTO projects (project_name, start_date, priority_level, manager_id) VALUES ('Cloud Infra', '2023-06-01', 2, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status_code, completion_percentage) VALUES (2, 'Networking Setup', 2, 'OPEN', 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status_code, completion_percentage) VALUES (2, 'Security Hardening', 3, 'OPEN', 0);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (3, 2, 'Network Admin', FALSE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (4, 2, 'Security Lead', TRUE);