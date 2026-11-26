DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT,
    client_name VARCHAR(255),
    is_template BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    department VARCHAR(100),
    access_level INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    priority INT,
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE,
    notes TEXT,
    tags TEXT,
    attachment_path TEXT,
    log_sequence INT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email) VALUES ('admin', 'admin@internal.com');
INSERT INTO projects (project_name, project_code, budget) VALUES ('Main System Migration', 'MSM-001', 50000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initial Database Schema Setup', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Hardening', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Access Mapping', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Migration Verification', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cleanup Old Tables', 'PENDING');
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN working_hours_per_week INT;
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN classification_level INT;
ALTER TABLE project_tasks ADD COLUMN error_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_error_message TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN reporting_manager_id INT;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verified_by INT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_ref TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_id INT;
ALTER TABLE projects ADD COLUMN internal_department_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INT;
ALTER TABLE users ADD COLUMN timezone_offset INT;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN documentation_updated BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN partner_org_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_id INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2)