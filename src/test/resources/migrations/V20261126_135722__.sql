DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_settings;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 3,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE TABLE company_settings (
    key VARCHAR(50) PRIMARY KEY,
    value VARCHAR(255)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    actor_id INTEGER,
    details TEXT
);

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_settings TO service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO service_account;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_milestones TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) 
VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-05-15');

INSERT INTO projects (name, description, owner_id) VALUES ('Alpha', 'Migration project', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_settings ADD COLUMN description TEXT;
ALTER TABLE company_settings ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_milestones ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE company_settings ADD COLUMN created_by VARCHAR(50);
ALTER TABLE company_settings ADD COLUMN version_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN communication_channel VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN goal_definition TEXT;
ALTER TABLE project_assignments ADD COLUMN task_role_mapping TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;