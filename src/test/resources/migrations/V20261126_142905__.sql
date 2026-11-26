DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE developer_role;
CREATE ROLE manager_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT developer_role TO alice_user;
GRANT manager_role TO bob_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SAL', 'Building B', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2023-01-01', 1, 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup VPC', 1);

ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO departments (name, code, location, budget, internal_contact) VALUES ('HR', 'HRM', 'Building C', 100000.00, 'HR_Admin');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number) VALUES ('Alice', 'Wonder', 'alice@corp.com', 2, '2022-05-10', '555-0101');
INSERT INTO projects (title, description, start_date, manager_id, status, priority_level) VALUES ('Refactoring', 'Clean up code', '2023-06-01', 1, 'PLANNED', 'HIGH');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Database Schema Change', 2, 40);

ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER[];

INSERT INTO departments (name, code, location, budget, internal_contact, department_head) VALUES ('Marketing', 'MKT', 'Building D', 150000.00, 'Mkt_Lead', 1);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number, salary_level) VALUES ('Bob', 'Builder', 'bob@corp.com', 1, '2019-09-09', '555-0202', 5);

INSERT INTO projects (title, description, start_date, manager_id, status, priority_level, tags) VALUES ('Branding', 'New company look', '2023-08-01', 2, 'PLANNED', 'MEDIUM', ARRAY['marketing', 'branding']);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours, dependencies) VALUES (2, 2, 'Design Logo', 1, 20, ARRAY[1]);

ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];

INSERT INTO departments (name, code, location, budget, internal_contact, department_head, active) VALUES ('IT Support', 'ITS', 'Building E', 75000.00, 'Helpdesk', 1, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number, salary_level, emergency_contact_name) VALUES ('Charlie', 'Day', 'charlie@corp.com', 3, '2021-12-01', '555-0303', 3, 'Alice Day');

INSERT INTO projects (title, description, start_date, manager_id, status, priority_level, tags, cost_center) VALUES ('Security Audit', 'Review server logs', '2023-09-01', 1, 'PLANNED', 'URGENT', ARRAY['security', 'audit'], 'CC-100');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours, dependencies, labels) VALUES (3, 3, 'Patch Servers', 1, 10, ARRAY[2], ARRAY['patching', 'maintenance']);

ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(50);

INSERT INTO departments (name, code, location, budget, internal_contact, department_head, active) VALUES ('Executive', 'EXE', 'Building F', 1000000.00, 'CEO_Office', 1, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, phone_number, salary_level, emergency_contact_name, bio) VALUES ('Dana', 'White', 'dana@corp.com', 4, '2010-01-01', '555-9999', 10, 'John Doe', 'Corporate leadership');

INSERT INTO projects (title, description, start_date, manager_id, status, priority_level, tags, cost_center, risk_score) VALUES ('Acquisition', 'Buy out startup', '2024-01-01', 1, 'PLANNED', 'CRITICAL', ARRAY['growth', 'legal'], 'CC-999', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours, dependencies, labels, milestone_name) VALUES (4, 4, 'Draft Contract', 1, 80, ARRAY[3], ARRAY['legal', 'review'], 'Initial Review');