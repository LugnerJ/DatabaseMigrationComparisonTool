DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action VARCHAR(255),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON user_audit_logs TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 450000);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@example.com', '2019-11-05', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'White', 'bob.white@example.com', '2022-07-19', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Charlie', 'Green', 'charlie.green@example.com', '2023-01-10', 75000);

INSERT INTO projects (name, start_date, status, department_id) VALUES ('Project Alpha', '2023-01-01', 'Active', 1);
INSERT INTO projects (name, start_date, status, department_id) VALUES ('Project Beta', '2023-02-01', 'Planning', 1);
INSERT INTO projects (name, start_date, status, department_id) VALUES ('Project Gamma', '2023-03-01', 'Completed', 3);

INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'Setup DB', 'Initialize main database', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-02-15');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (2, 'Auth Module', 'Implement OAuth2', 1, '2023-03-01');

INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('timeout_seconds', '30');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE system_settings ADD COLUMN description TEXT;

UPDATE system_settings SET description = 'Maximum concurrent database connections' WHERE setting_key = 'max_connections';
UPDATE system_settings SET description = 'Default request timeout' WHERE setting_key = 'timeout_seconds';
UPDATE system_settings SET description = 'Flag to toggle maintenance mode' WHERE setting_key = 'maintenance_mode';

INSERT INTO user_audit_logs (username, action, details) VALUES ('admin', 'INIT', 'Initial database setup performed');
INSERT INTO user_audit_logs (username, action, details) VALUES ('admin', 'MIGRATE', 'Added columns to tables');
INSERT INTO user_audit_logs (username, action, details) VALUES ('admin', 'DATA_POP', 'Populated initial data');