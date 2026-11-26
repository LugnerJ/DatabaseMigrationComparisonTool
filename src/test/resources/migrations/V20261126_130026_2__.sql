DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS readonly_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    established_date DATE,
    internal_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_notes TEXT
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_analyst;

INSERT INTO departments (name, budget, head_of_department, established_date, internal_code) 
VALUES ('Research', 500000.00, 'Dr. Aris', '2020-01-01', 'R-001');

INSERT INTO users (username, email, first_name, last_name, department_id, role)
VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 1, 'admin');

INSERT INTO projects (title, description, owner_id, department_id, start_date, status)
VALUES ('Alpha Project', 'Main research project', 1, 1, '2023-01-01', 'in-progress');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score)
VALUES (1, 'Initial Setup', 1, '2023-12-31', 5);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN personal_bio TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN github_username VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE users ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN hourly_rate_cents INTEGER;
ALTER TABLE users ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE users ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN badge_number INTEGER;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN locked_at TIMESTAMP;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN staging_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN prod_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN build_server_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN geo_location_restriction VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN kanban_board_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN secondary_tech_stack TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_only BOOLEAN;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN business_hours_start TIME;
ALTER TABLE departments ADD COLUMN business_hours_end TIME;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN asset_tag_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN public_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN vision_statement TEXT;
ALTER TABLE departments ADD COLUMN culture_score INTEGER;
ALTER TABLE departments ADD COLUMN retention_bonus_rate NUMERIC(5, 4);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN next_audit_date DATE;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN cafeteria_available BOOLEAN;
ALTER TABLE departments ADD COLUMN parking_spaces_assigned INTEGER;
ALTER TABLE departments ADD COLUMN shuttle_service_available BOOLEAN;
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN incident_response_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN country_iso VARCHAR(5);