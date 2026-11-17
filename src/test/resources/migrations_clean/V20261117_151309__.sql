DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS support_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    label VARCHAR(50),
    priority INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    owner_id INTEGER REFERENCES employees(id),
    category_id INTEGER REFERENCES categories(id),
    deadline DATE,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

CREATE TABLE system_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER support_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT ON categories TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

GRANT SELECT, INSERT ON project_tasks TO support_user;
GRANT SELECT ON projects TO support_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE system_settings ADD COLUMN is_enabled BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Human Resources', 150000.00), ('Finance', 300000.00);
INSERT INTO categories (label, priority) VALUES ('Urgent', 1), ('Maintenance', 2), ('R&D', 3);
INSERT INTO employees (first_name, last_name, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 1, 95000.00, '2020-01-15'), ('Bob', 'Jones', 2, 60000.00, '2019-05-20'), ('Charlie', 'Brown', 1, 85000.00, '2021-03-10');
INSERT INTO projects (title, owner_id, category_id, deadline, budget_allocated) VALUES ('Migration Project', 1, 3, '2025-12-31', 50000.00), ('Internal Portal', 3, 2, '2024-06-30', 25000.00);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Schema design', 40), (1, 'Data ingestion', 80), (2, 'Frontend styling', 30);
INSERT INTO audit_logs (action_type, target_table, severity_level) VALUES ('CREATE', 'projects', 1), ('UPDATE', 'employees', 2);
INSERT INTO system_settings (config_key, config_value, is_enabled) VALUES ('maintenance_mode', 'false', false), ('version', '1.0.0', true);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead'), (1, 3, 'Dev'), (2, 3, 'Dev');

-- Ensuring consistency in data
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE projects SET status = 'Active', progress_percentage = 25 WHERE id = 1;
UPDATE projects SET status = 'Planning', progress_percentage = 5 WHERE id = 2;
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE project_tasks SET priority_score = 10, assigned_to = 1 WHERE task_description = 'Schema design';
UPDATE project_tasks SET priority_score = 8, assigned_to = 3 WHERE task_description = 'Data ingestion';
UPDATE project_tasks SET priority_score = 5, assigned_to = 3 WHERE task_description = 'Frontend styling';
UPDATE categories SET description = 'High priority projects' WHERE label = 'Urgent';
UPDATE categories SET description = 'Routine system upkeep' WHERE label = 'Maintenance';
UPDATE categories SET description = 'Research and Development tasks' WHERE label = 'R&D';
UPDATE audit_logs SET user_name = 'admin' WHERE log_id = 1;
UPDATE audit_logs SET user_name = 'manager_user' WHERE log_id = 2;