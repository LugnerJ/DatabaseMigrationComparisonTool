DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    office_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employee_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employee_profiles(id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);
CREATE TABLE company_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_by VARCHAR(100),
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN', 'Building E');
INSERT INTO departments (name, code, location) VALUES ('Operations', 'OPS', 'Building F');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary_grade) VALUES (1, 'John', 'Doe', 'j.doe@company.com', 5);
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary_grade) VALUES (2, 'Jane', 'Smith', 'j.smith@company.com', 4);
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Cloud Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Database Refactor', 25000.00, 'PLANNED');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Migrate DB', 1, 80);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Index Tuning', 2, 20);
INSERT INTO company_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO company_settings (setting_key, setting_value, updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by, description) VALUES ('INSERT', 'department', 1, 'system', 'Created ENG department');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by, description) VALUES ('INSERT', 'department', 2, 'system', 'Created HR department');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by, description) VALUES ('INSERT', 'employee', 1, 'system', 'Onboarded John Doe');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by, description) VALUES ('INSERT', 'project', 1, 'system', 'Started Cloud Migration');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by, description) VALUES ('INSERT', 'project', 2, 'system', 'Started Database Refactor');
ALTER TABLE employee_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE company_settings ADD COLUMN description TEXT;
ALTER TABLE employee_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE company_settings ADD COLUMN is_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER REFERENCES employee_profiles(id);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100)