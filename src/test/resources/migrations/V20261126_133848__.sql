DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INT DEFAULT 1,
    last_login TIMESTAMP,
    preferences_data TEXT,
    full_name VARCHAR(200)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) UNIQUE NOT NULL,
    manager_id INT,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    established_date DATE,
    department_code VARCHAR(10),
    is_operational BOOLEAN DEFAULT TRUE,
    office_floor INT,
    description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_score INT,
    total_estimated_hours INT,
    project_lead_id INT,
    project_documentation TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_in_project VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocation INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_profiles(user_id),
    task_title VARCHAR(500),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_cost_center_id INT,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Engineering', 500000.00, 'ENG');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Marketing', 200000.00, 'MKT');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Human Resources', 150000.00, 'HR');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Sales', 300000.00, 'SAL');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Research', 800000.00, 'RND');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Logistics', 250000.00, 'LOG');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Finance', 400000.00, 'FIN');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Operations', 600000.00, 'OPS');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Legal', 100000.00, 'LEG');
INSERT INTO company_departments (dept_name, budget, department_code) VALUES ('Customer Support', 120000.00, 'CS');

INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (1, 'admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (2, 'john_doe', 'john@corp.com', 'John Doe');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (3, 'jane_smith', 'jane@corp.com', 'Jane Smith');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (4, 'bob_brown', 'bob@corp.com', 'Bob Brown');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (5, 'alice_white', 'alice@corp.com', 'Alice White');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (6, 'charlie_green', 'charlie@corp.com', 'Charlie Green');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (7, 'diana_black', 'diana@corp.com', 'Diana Black');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (8, 'evan_blue', 'evan@corp.com', 'Evan Blue');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (9, 'fiona_red', 'fiona@corp.com', 'Fiona Red');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (10, 'george_gold', 'george@corp.com', 'George Gold');

INSERT INTO projects (project_name, dept_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Q4 Ad Campaign', 2, 'Planning');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Internal Audit', 7, 'Completed');
INSERT INTO projects (project_name, dept_id, status) VALUES ('New Product R&D', 5, 'In Progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Warehouse Automation', 6, 'Planning');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Compliance Review', 9, 'Active');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Staff Training', 3, 'Active');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Global Sales Expansion', 4, 'Planning');
INSERT INTO projects (project_name, dept_id, status) VALUES ('System Integration', 1, 'In Progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Help Desk Upgrade', 10, 'In Progress');

ALTER TABLE users_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN department_id INT;
ALTER TABLE users_profiles ADD COLUMN salary_bracket INT;
ALTER TABLE users_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN security_clearance INT;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN manager_id INT;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_value INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN source_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INT;

ALTER TABLE company_departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN head_office_address TEXT;
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE company_departments ADD COLUMN fiscal_year_start_month INT;
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN audit_frequency_days INT;
ALTER TABLE company_departments ADD COLUMN max_headcount INT;
ALTER TABLE company_departments ADD COLUMN primary_language VARCHAR(50);

ALTER TABLE project_members ADD COLUMN hours_logged INT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN assignment_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_overlap_notified BOOLEAN;
ALTER TABLE project_members ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_members ADD COLUMN project_specific_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_training_completed BOOLEAN;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;

UPDATE users_profiles SET internal_phone = '555-0100' WHERE user_id = 1;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE project_tasks SET priority_value = 1 WHERE task_id = 1;
UPDATE company_departments SET region_name = 'North America' WHERE dept_id = 1;
UPDATE project_members SET hours_logged = 40 WHERE member_id = 1;
UPDATE users_profiles SET salary_bracket = 5 WHERE user_id = 2;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 2;
UPDATE project_tasks SET work_type = 'Coding' WHERE task_id = 2;
UPDATE company_departments SET cost_center_code = 'CC-001' WHERE dept_id = 2;
UPDATE project_members SET hourly_rate = 50.00 WHERE member_id = 2;

CREATE TABLE project_history (
    history_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by INT REFERENCES users_profiles(user_id),
    previous_state TEXT,
    new_state TEXT,
    approval_status VARCHAR(50),
    system_log_reference VARCHAR(100),
    is_audit_entry BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    record_id INT,
    performed_by INT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    sql_statement_hash VARCHAR(64),
    severity_level VARCHAR(20)
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_by INT,
    environment_name VARCHAR(50),
    is_encrypted BOOLEAN,
    description TEXT,
    module_name VARCHAR(100),
    is_mutable BOOLEAN,
    version_number INT
);

CREATE TABLE notification_queue (
    notification_id SERIAL PRIMARY KEY,
    user_id INT,
    message_content TEXT,
    delivery_status VARCHAR(20),
    sent_at TIMESTAMP,
    retry_count INT,
    channel_type VARCHAR(20),
    priority VARCHAR(10),
    template_id VARCHAR(50),
    is_read BOOLEAN DEFAULT FALSE
);

CREATE TABLE resource_inventory (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    category VARCHAR(100),
    purchase_date DATE,
    warranty_expiry DATE,
    assigned_to_user_id INT,
    current_status VARCHAR(50),
    serial_number VARCHAR(255),
    location_id INT,
    replacement_value NUMERIC(12, 2)
);