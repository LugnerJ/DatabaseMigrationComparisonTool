DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS access_tokens;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER DEFAULT 1,
    is_manager BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'PLANNED',
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER DEFAULT 3
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    target_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    last_modified TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    user_email VARCHAR(150),
    login_time TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE access_tokens (
    token_id SERIAL PRIMARY KEY,
    token_string VARCHAR(255),
    expires_at TIMESTAMP WITHOUT TIME ZONE,
    is_revoked BOOLEAN DEFAULT FALSE
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;
GRANT SELECT ON system_configurations TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON access_tokens TO migration_app_user;

INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'B1');
INSERT INTO departments (dept_name, location_code) VALUES ('Marketing', 'B2');
INSERT INTO departments (dept_name, location_code) VALUES ('Human Resources', 'A1');
INSERT INTO departments (dept_name, location_code) VALUES ('Finance', 'A2');
INSERT INTO departments (dept_name, location_code) VALUES ('Sales', 'C1');

INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1);
INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 2);
INSERT INTO employee_details (first_name, last_name, email, dept_id) VALUES ('Emily', 'Davis', 'edavis@corp.com', 3);

INSERT INTO projects (proj_name, status, budget) VALUES ('Migration Alpha', 'ACTIVE', 50000.00);
INSERT INTO projects (proj_name, status, budget) VALUES ('Beta Release', 'PLANNED', 75000.00);
INSERT INTO projects (proj_name, status, budget) VALUES ('Gamma Research', 'HALTED', 25000.00);

INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (1, 'Initial Setup', 10);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (1, 'Data Migration', 40);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (2, 'UX Design', 20);

INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_configurations (config_key, config_value) VALUES ('TIMEOUT_MS', '30000');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENABLE_LOGGING', 'TRUE');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN device_info VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN extra_data VARCHAR(255);
ALTER TABLE access_tokens ADD COLUMN scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;