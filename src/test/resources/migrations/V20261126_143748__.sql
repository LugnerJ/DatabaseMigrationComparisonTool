DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_audit_logs;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS service_requests;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS guest_auditor;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE client_contacts (
    contact_id INTEGER PRIMARY KEY,
    client_name VARCHAR(200),
    phone_number VARCHAR(20),
    email_address VARCHAR(100),
    last_contact_date DATE
);

CREATE TABLE service_requests (
    request_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_contacts(contact_id),
    description TEXT,
    urgency_score INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON user_audit_logs TO guest_auditor;
GRANT SELECT ON client_contacts TO guest_auditor;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', TRUE, 5, 'ENG');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', TRUE, 4, 'SLS');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (2, 'Legacy Refactor', '2023-06-01', '2024-06-01', 'PLANNED', 2);
INSERT INTO project_tasks VALUES (1001, 1, 'Analyze Infrastructure', 40, 10, FALSE);
INSERT INTO project_tasks VALUES (1002, 1, 'Setup Kubernetes', 120, 0, FALSE);
INSERT INTO project_tasks VALUES (1003, 2, 'DB Schema Optimization', 80, 0, FALSE);
INSERT INTO client_contacts VALUES (1, 'Acme Corp', '555-0101', 'contact@acme.com', '2023-09-01');
INSERT INTO service_requests (client_id, description, urgency_score, assigned_employee_id) VALUES (1, 'Fix API latency', 3, 101);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE client_contacts ADD COLUMN is_vip BOOLEAN;
ALTER TABLE service_requests ADD COLUMN resolution_date DATE;
ALTER TABLE service_requests ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE user_audit_logs ALTER COLUMN username SET DATA TYPE VARCHAR(200);
ALTER TABLE client_contacts ALTER COLUMN client_name SET DATA TYPE VARCHAR(255);
ALTER TABLE service_requests ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE service_requests ADD COLUMN created_at TIMESTAMP;
ALTER TABLE service_requests ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN shift_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE client_contacts ADD COLUMN account_manager_id INTEGER;
ALTER TABLE client_contacts ADD COLUMN industry_sector VARCHAR(50);
ALTER TABLE service_requests ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE service_requests ADD COLUMN error_code INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN current_milestone INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE client_contacts ADD COLUMN website_url VARCHAR(500);
ALTER TABLE client_contacts ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE service_requests ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE service_requests ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN session_count INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN escalation_count INTEGER;
ALTER TABLE client_contacts ADD COLUMN registration_date DATE;
ALTER TABLE client_contacts ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE service_requests ADD COLUMN internal_notes TEXT;
ALTER TABLE service_requests ADD COLUMN sla_deadline TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN access_card_required BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN custom_metadata_key VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE client_contacts ADD COLUMN total_spend NUMERIC(18, 2);
ALTER TABLE client_contacts ADD COLUMN churn_risk_factor INTEGER;
ALTER TABLE service_requests ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE service_requests ADD COLUMN target_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN occupancy_rate NUMERIC(5, 2);