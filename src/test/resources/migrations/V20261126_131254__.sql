DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS department_heads;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS performance_reviews;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS auditor_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE auditor_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50),
    last_login_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(255),
    billing_address TEXT,
    industry_sector VARCHAR(100),
    contract_signed_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_profiles(client_id),
    project_name VARCHAR(255),
    budget_amount NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES user_accounts(user_id),
    task_hours_estimate INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_accounts(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_accounts(user_id),
    assignment_role VARCHAR(100)
);

CREATE TABLE department_heads (
    dept_id SERIAL PRIMARY KEY,
    head_name VARCHAR(255),
    dept_name VARCHAR(255),
    office_location VARCHAR(100)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity_level VARCHAR(20),
    log_message TEXT,
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    environment_type VARCHAR(50)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    hire_date DATE,
    salary_grade VARCHAR(10),
    department_id INTEGER
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    review_date DATE,
    rating_score INTEGER,
    reviewer_comments TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

ALTER TABLE user_accounts ADD COLUMN bio_data TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE client_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);

INSERT INTO configuration_settings (config_key, config_value, environment_type) VALUES ('APP_NAME', 'EnterpriseSystem', 'PRODUCTION');
INSERT INTO configuration_settings (config_key, config_value, environment_type) VALUES ('TIMEOUT_SECONDS', '300', 'PRODUCTION');
INSERT INTO configuration_settings (config_key, config_value, environment_type) VALUES ('MAX_CONNECTIONS', '100', 'PRODUCTION');
INSERT INTO configuration_settings (config_key, config_value, environment_type) VALUES ('LOG_LEVEL', 'DEBUG', 'PRODUCTION');
INSERT INTO configuration_settings (config_key, config_value, environment_type) VALUES ('ENCRYPTION_MODE', 'AES256', 'PRODUCTION');

CREATE INDEX idx_user_email ON user_accounts(email_address);
CREATE INDEX idx_project_client ON projects(client_id);
CREATE INDEX idx_task_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_audit_table ON audit_trails(table_name);
CREATE INDEX idx_emp_name ON employee_records(full_name);
CREATE INDEX idx_project_priority ON projects(priority_level);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_log_time ON system_logs(occured_at);
CREATE INDEX idx_config_env ON configuration_settings(environment_type);
CREATE INDEX idx_assign_user ON project_assignments(user_id);