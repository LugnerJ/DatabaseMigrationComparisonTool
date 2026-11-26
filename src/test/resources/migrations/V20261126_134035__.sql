DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS reader_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reader_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE reader_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO reader_role;
GRANT SELECT ON employees TO reader_role;
GRANT SELECT ON projects TO reader_role;
GRANT SELECT ON tasks TO reader_role;
GRANT SELECT ON task_logs TO reader_role;
GRANT SELECT ON project_assignments TO reader_role;
GRANT manager_role TO admin_user;
GRANT reader_role TO reader_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 2000000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate on-prem infrastructure to cloud', 'in-progress');
INSERT INTO tasks (proj_id, title, priority, assigned_to) VALUES (1, 'Database Migration', 1, 1);
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_logs (task_id, change_description, actor_id) VALUES (1, 'Initial task creation', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;

INSERT INTO departments (name, location, budget, internal_code, floor_number, is_remote_friendly) VALUES ('HR', 'Remote', 100000.00, 'HR01', 0, TRUE);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, phone_number, office_room) VALUES ('Alice', 'Brown', 'alice.b@example.com', 3, 75000, '555-0101', 'Remote');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, phone_number, office_room) VALUES ('Bob', 'White', 'bob.w@example.com', 1, 85000, '555-0102', '101A');
INSERT INTO projects (title, description, status, client_name, priority_level) VALUES ('Legacy Cleanup', 'Cleanup of old codebases', 'backlog', 'Internal', 3);
INSERT INTO tasks (proj_id, title, priority, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Audit', 2, 2, 40, 10);
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 2, 'Senior Auditor');
INSERT INTO task_logs (task_id, change_description, actor_id) VALUES (2, 'Assigned to audit task', 2);
INSERT INTO task_logs (task_id, change_description, actor_id) VALUES (1, 'Updated priority to high', 1);
INSERT INTO task_logs (task_id, change_description, actor_id) VALUES (2, 'Completed phase one', 2)