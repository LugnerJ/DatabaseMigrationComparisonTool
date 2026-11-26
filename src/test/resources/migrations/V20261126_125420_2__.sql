DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS external_partners;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    description TEXT,
    allocated_hours INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    status VARCHAR(50),
    difficulty_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_cost INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_executed VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100),
    action_performed VARCHAR(50)
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_modified_by VARCHAR(100)
);
CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    contact_email VARCHAR(255),
    account_manager_id INTEGER REFERENCES employees(id),
    is_premium BOOLEAN DEFAULT FALSE,
    contract_start DATE
);
CREATE TABLE external_partners (
    partner_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(255),
    service_provided VARCHAR(255),
    agreement_expiry DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE client_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE client_profiles ADD COLUMN internal_rating INTEGER;
ALTER TABLE external_partners ADD COLUMN rating_score INTEGER;
ALTER TABLE external_partners ADD COLUMN compliance_status VARCHAR(50);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Legacy Cleanup', 'Pending');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAINTENANCE_MODE', 'OFF');
INSERT INTO client_profiles (full_name, contact_email) VALUES ('Acme Corp', 'contact@acme.com');
INSERT INTO external_partners (company_name, service_provided) VALUES ('Cloud Hosting Inc', 'Hosting');
INSERT INTO task_comments (comment_text) VALUES ('Initial comment structure');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('LOGIN', 'admin');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('TABLE_CREATE', 'root');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('SCHEMA_UPDATE', 'admin');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('GRANT_ACCESS', 'admin');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('SYSTEM_INIT', 'system');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('CONFIG_UPDATE', 'admin');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('USER_CREATE', 'admin');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('USER_CREATE', 'admin');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('PROJECT_ASSIGN', 'manager');
INSERT INTO audit_logs (event_type, user_executed) VALUES ('TASK_ASSIGN', 'manager');