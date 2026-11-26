DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    user_initiated VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, 90000);

INSERT INTO projects (title, description, budget, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 50000.00, 'In Progress');
INSERT INTO projects (title, description, budget, status) VALUES ('Q4 Marketing Campaign', 'New social media rollout', 25000.00, 'Planned');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completed) VALUES (1, 'Setup VPC', 1, 1, TRUE);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completed) VALUES (1, 'Database Schema Design', 2, 3, FALSE);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, completed) VALUES (2, 'Design Banners', 1, NULL, FALSE);

INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'employees', 'admin');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'projects', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET phone_number = '555-0101', office_location = 'Building A' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_location = 'Building B' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_location = 'Building A' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_location = 'Building C' WHERE id = 4;

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 4 WHERE id = 2;

UPDATE departments SET budget_center = 'CENTER-100' WHERE code = 'ENG';
UPDATE departments SET budget_center = 'CENTER-200' WHERE code = 'HR';
UPDATE departments SET budget_center = 'CENTER-300' WHERE code = 'FIN';

UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Database Schema Design';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Design Banners';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Marketing Lead');

DELETE FROM audit_logs WHERE event_name = 'DELETE';

INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('UPDATE', 'employees', 'migration_script');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('UPDATE', 'projects', 'migration_script');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('UPDATE', 'departments', 'migration_script');

-- Final sanity check logs
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('SCHEMA_FINALIZED', 'all', 'system');