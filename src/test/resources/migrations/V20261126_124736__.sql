DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    record_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage INTEGER,
    is_primary BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN validation_code UUID;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 1001, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Alice Smith', 'West');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 1002, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'John Doe', 'East');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000, TRUE, '555-0101', 'Room 101');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 75000, TRUE, '555-0102', 'Room 102');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 101, 'PROJ-CLD-01');
INSERT INTO projects VALUES (502, 'Data Warehouse', '2023-06-01', '2024-06-01', 'Planning', 2, 101, 'PROJ-DWH-02');

INSERT INTO tasks VALUES (1001, 501, 'Setup VPC', 'Configure VPC and subnets', 102, '2023-02-01', 40, 'High', FALSE);
INSERT INTO tasks VALUES (1002, 501, 'Database Migration', 'Migrate production data', 102, '2023-03-01', 80, 'Critical', TRUE);

INSERT INTO task_comments VALUES (9001, 1001, 101, 'Initial setup complete', CURRENT_TIMESTAMP, 'Public', '192.168.1.1');
INSERT INTO task_comments VALUES (9002, 1001, 102, 'Waiting for network approval', CURRENT_TIMESTAMP, 'Internal', '192.168.1.2');

INSERT INTO project_members VALUES (1, 501, 101, 'Lead Architect', '2023-01-01', 'Level 3', 101);
INSERT INTO project_members VALUES (2, 501, 102, 'Developer', '2023-01-15', 'Level 2', 101);

INSERT INTO project_assignments VALUES (5001, 1001, 102, 100, TRUE, 'Admin', 'f47ac10b-58cc-4372-a567-0e02b2c3d479');
INSERT INTO project_assignments VALUES (5002, 1002, 102, 50, FALSE, 'Admin', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11');