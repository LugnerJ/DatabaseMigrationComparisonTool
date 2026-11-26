DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-01');
INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT-01');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-11-20', 2);
INSERT INTO projects (proj_name, start_date, end_date, manager_id) VALUES ('Migration Alpha', '2024-01-01', '2024-06-30', 1);
INSERT INTO tasks (proj_id, task_description, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (proj_id, task_description, priority, estimated_hours) VALUES (1, 'Data Import', 2, 80);
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 2, 'Project Analyst');

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2023-05-10', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'White', 'bob.white@example.com', '2023-06-12', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Green', 'charlie.green@example.com', '2023-07-01', 2);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level) VALUES ('Cloud Shift', '2024-02-01', '2024-12-31', 2, 2);
INSERT INTO tasks (proj_id, task_description, priority, estimated_hours) VALUES (2, 'Networking Setup', 1, 120);
INSERT INTO tasks (proj_id, task_description, priority, estimated_hours) VALUES (2, 'Security Audit', 1, 60);
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 3, 'DevOps Engineer');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 4, 'Cloud Consultant');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 5, 'Security Specialist');

ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET is_active = TRUE WHERE emp_id > 0;
UPDATE projects SET status = 'active' WHERE status = 'planned';
UPDATE tasks SET priority = 1 WHERE priority IS NULL;
UPDATE departments SET internal_code = 'GEN-99' WHERE internal_code IS NULL;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN manager_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO tasks (proj_id, task_description, priority, estimated_hours) VALUES (1, 'Final Review', 3, 20);
INSERT INTO tasks (proj_id, task_description, priority, estimated_hours) VALUES (2, 'User Acceptance', 2, 40);

GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;