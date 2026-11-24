DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_members (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES department_members(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES department_members(id),
    username VARCHAR(50) UNIQUE,
    bio TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    performed_by VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON department_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON department_members TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);

INSERT INTO department_members (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000);
INSERT INTO department_members (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 78000);
INSERT INTO department_members (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 65000);

INSERT INTO projects (department_id, title, description, start_date, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', 'in-progress');
INSERT INTO projects (department_id, title, description, start_date, status) VALUES (2, 'Brand Refresh', 'New logo and identity', '2023-06-01', 'planned');

INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_LOGIN_ATTEMPTS', '5');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_configurations (config_key, config_value) VALUES ('DEFAULT_LANGUAGE', 'EN');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENABLE_LOGGING', 'TRUE');
INSERT INTO system_configurations (config_key, config_value) VALUES ('SESSION_TIMEOUT', '3600');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);