DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_svc;
DROP USER IF EXISTS reporting_user;

CREATE USER migration_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role_rank INT DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    manager_id INT REFERENCES user_profiles(id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    estimated_hours INT,
    difficulty_score FLOAT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    user_id INT REFERENCES user_profiles(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    log_entry TEXT,
    severity_level INT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (code, name, location, budget_allocation) VALUES ('ENG', 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (code, name, location, budget_allocation) VALUES ('HR', 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (code, name, location, budget_allocation) VALUES ('FIN', 'Finance', 'Building C', 200000.00);

INSERT INTO user_profiles (username, email, department_id, role_rank) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO user_profiles (username, email, department_id, role_rank) VALUES ('dev_user', 'dev@corp.com', 1, 5);

INSERT INTO projects (title, manager_id, start_date, priority_level, status) VALUES ('Cloud Migration', 1, '2023-01-01', 5, 'IN_PROGRESS');
INSERT INTO projects (title, manager_id, start_date, priority_level, status) VALUES ('Office Renovation', 2, '2023-06-01', 2, 'PLANNED');

INSERT INTO project_tasks (project_id, task_name, description, estimated_hours, difficulty_score) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 40, 8.5);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours, difficulty_score) VALUES (1, 'Database Migration', 'Migrate legacy data', 80, 9.2);

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);

GRANT SELECT, INSERT, UPDATE ON departments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON projects TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON audit_trails TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON project_logs TO reporting_user;

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN request_id UUID;
ALTER TABLE departments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INT;
ALTER TABLE task_assignments ADD COLUMN status_code VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN error_code INT;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_assignments ADD COLUMN priority_rank INT;
ALTER TABLE audit_trails ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE project_logs ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE audit_trails ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE task_assignments ADD COLUMN reviewer_id INT;
ALTER TABLE audit_trails ADD COLUMN resource_id INT;
ALTER TABLE project_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN supervisor_id INT;
ALTER TABLE user_profiles ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN estimation_method VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN hours_spent INT;
ALTER TABLE audit_trails ADD COLUMN module_scope VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN log_priority INT;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE task_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN client_id INT;
ALTER TABLE project_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(500);
ALTER TABLE projects ADD COLUMN created_by_user_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN feedback TEXT;
ALTER TABLE audit_trails ADD COLUMN application_name VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN device_type VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN memory_usage_mb INT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE user_profiles ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN deadline DATE;
ALTER TABLE audit_trails ADD COLUMN request_method VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN cpu_usage_pct FLOAT;
ALTER TABLE departments ADD COLUMN notes TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN type_code VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN role_description TEXT;
ALTER TABLE audit_trails ADD COLUMN response_code INT;
ALTER TABLE project_logs ADD COLUMN process_id INT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN linked_profile_id INT;
ALTER TABLE projects ADD COLUMN archived_date DATE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE task_assignments ADD COLUMN sequence_order INT;
ALTER TABLE audit_trails ADD COLUMN remote_ip VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN duration_ms INT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_questions_hash VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE task_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN platform VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN service_name VARCHAR(100);