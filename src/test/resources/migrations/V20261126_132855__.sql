DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reader_role;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_id INTEGER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(200),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE reader_role;
CREATE ROLE analyst_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT reader_role TO app_user;
GRANT analyst_role TO app_user;
GRANT SELECT ON departments TO reader_role;
GRANT SELECT ON employees TO reader_role;
GRANT SELECT ON tasks TO reader_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO analyst_role;
GRANT SELECT, INSERT ON audit_logs TO analyst_role;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1500000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'Building C');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 80000);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Database Migration', 'Perform schema migration for Q4', 1, 1);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Update Docs', 'Review technical documentation', 3, 2);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial analysis complete');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Testing on staging environment');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for stakeholder feedback');
INSERT INTO project_assignments (employee_id, project_name, role_name, hours_allocated) VALUES (1, 'Alpha', 'Lead', 40);
INSERT INTO project_assignments (employee_id, project_name, role_name, hours_allocated) VALUES (2, 'Beta', 'Developer', 20);
INSERT INTO project_assignments (employee_id, project_name, role_name, hours_allocated) VALUES (3, 'Gamma', 'Coordinator', 30);
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('LOGIN', 0, 'admin');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('INSERT', 1, 'system');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('UPDATE', 1, 'system');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');
INSERT INTO audit_logs (event_type, entity_id, actor) VALUES ('SCHEMA_CHANGE', 0, 'migration_script');