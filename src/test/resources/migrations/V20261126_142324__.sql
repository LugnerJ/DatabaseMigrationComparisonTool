DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;
GRANT SELECT ON tasks TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT employee_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 92000);
INSERT INTO projects (name, start_date, end_date, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress');
INSERT INTO tasks (proj_id, title, description, priority, due_date) VALUES (1, 'Setup DB', 'Initialize PostgreSQL', 1, '2024-02-01');
INSERT INTO task_comments (task_id, emp_id, content) VALUES (1, 1, 'Initial setup completed');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_metadata ADD COLUMN version_number INTEGER;
ALTER TABLE organization_metadata ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN auditor_id INTEGER;

INSERT INTO organization_metadata (key_name, key_value, version_number) VALUES ('DB_SCHEMA', 'v1.0.0', 1);
INSERT INTO organization_metadata (key_name, key_value, version_number) VALUES ('MAINTENANCE_MODE', 'false', 1);
INSERT INTO organization_metadata (key_name, key_value, version_number) VALUES ('API_ENDPOINT', 'https://api.internal', 1);
INSERT INTO organization_metadata (key_name, key_value, version_number) VALUES ('LOG_LEVEL', 'INFO', 1);
INSERT INTO organization_metadata (key_name, key_value, version_number) VALUES ('REGION', 'US-EAST', 1);

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE tasks SET priority = 2 WHERE priority = 1;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Setup DB';

DELETE FROM task_comments WHERE content = 'Initial setup completed';
DELETE FROM projects WHERE name = 'Legacy Project';
DELETE FROM employees WHERE email = 'old.employee@company.com';
DELETE FROM departments WHERE name = 'Temporary';
DELETE FROM organization_metadata WHERE key_name = 'DEPRECATED_KEY';

INSERT INTO project_assignments (proj_id, details, completion_status) VALUES (1, 'Phase 1 assigned', 'Pending');
INSERT INTO project_assignments (proj_id, details, completion_status) VALUES (1, 'Phase 2 assigned', 'Pending');
INSERT INTO project_assignments (proj_id, details, completion_status) VALUES (1, 'Phase 3 assigned', 'Not Started');

ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN emp_id TO id;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME TO units;
ALTER TABLE units RENAME COLUMN dept_id TO id;
ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE initiatives RENAME COLUMN proj_id TO id;
ALTER TABLE tasks RENAME COLUMN task_id TO id;
ALTER TABLE task_comments RENAME COLUMN comment_id TO id;