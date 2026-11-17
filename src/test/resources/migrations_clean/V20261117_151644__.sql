DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO alice_user;
GRANT analyst_role TO bob_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2023-02-20', 82000);

INSERT INTO projects (project_name, manager_id, start_date, end_date, status) 
VALUES ('Cloud Migration', 1, '2023-06-01', '2024-06-01', 'In Progress');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date)
VALUES (1, 'Setup AWS environment', 1, 1, '2023-07-01 12:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_estimate NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN regional_director_id INTEGER;
ALTER TABLE departments ADD COLUMN office_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;

-- Complex update logic simulations
UPDATE employees SET salary = salary + 5000 WHERE salary < 90000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE due_date < CURRENT_TIMESTAMP AND is_completed = FALSE;

-- Metadata additions
CREATE TABLE project_audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    last_modified TIMESTAMP
);

INSERT INTO system_settings (setting_key, setting_value, last_modified) VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_modified) VALUES ('max_connections', '100', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_modified) VALUES ('app_version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_modified) VALUES ('default_timezone', 'UTC', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, last_modified) VALUES ('enable_notifications', 'true', CURRENT_TIMESTAMP);

ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN assigned_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE TABLE project_documents (
    doc_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    file_name VARCHAR(255),
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP
);

INSERT INTO project_documents (project_id, file_name, file_type, uploaded_at) VALUES (1, 'Requirements.pdf', 'PDF', CURRENT_TIMESTAMP);
INSERT INTO project_documents (project_id, file_name, file_type, uploaded_at) VALUES (1, 'Architecture.docx', 'DOCX', CURRENT_TIMESTAMP);

-- Dummy cleanup/verification
DELETE FROM project_audit_logs WHERE log_id < 0;
UPDATE employees SET active = FALSE WHERE id = 9999;