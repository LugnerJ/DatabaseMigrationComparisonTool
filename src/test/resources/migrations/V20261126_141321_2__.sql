DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    department_id INTEGER,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO users (username, email, role, department_id) VALUES ('alice_mgr', 'alice@company.com', 'Manager', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('bob_dev', 'bob@company.com', 'Developer', 1);
INSERT INTO projects (title, description, start_date, department_id) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2024-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Audit', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Export', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Cleanup', 5);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN roadmap_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE users ADD COLUMN identification_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_id VARCHAR(20);
ALTER TABLE users ADD COLUMN vacation_days_balance INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_subtask BOOLEAN;
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE users ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(20);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE users ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE users ADD COLUMN medical_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_total FLOAT;
ALTER TABLE departments ADD COLUMN security_zone_id VARCHAR(20);
ALTER TABLE users ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN;
ALTER TABLE departments ADD COLUMN emergency_exit_route VARCHAR(50);
ALTER TABLE users ADD COLUMN training_completion_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER