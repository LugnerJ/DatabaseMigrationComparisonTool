DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(512),
    department_code VARCHAR(50),
    employment_date DATE,
    salary_grade INTEGER DEFAULT 1,
    office_location VARCHAR(100),
    phone_number VARCHAR(30)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    region_id INTEGER,
    business_unit VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    documentation_url TEXT,
    version_label VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100,
    reporting_line_id INTEGER,
    access_level INTEGER DEFAULT 1,
    notes TEXT,
    skill_tag VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500),
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    phase_identifier VARCHAR(50),
    milestone_marker BOOLEAN DEFAULT FALSE,
    internal_ref_id VARCHAR(100)
);
INSERT INTO users (username, email, full_name, department_code) VALUES ('admin_user', 'admin@enterprise.local', 'System Administrator', 'IT');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Alpha Migration', 50000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Beta Deployment', 75000.00, 'PENDING');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Gamma Research', 120000.00, 'ACTIVE');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Delta Infrastructure', 95000.00, 'CLOSED');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Epsilon Analytics', 30000.00, 'ACTIVE');
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(255);
ALTER TABLE users ADD COLUMN password_hash_v2 VARCHAR(512);
ALTER TABLE users ADD COLUMN security_question_id INTEGER;
ALTER TABLE users ADD COLUMN security_answer_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_failed_attempt TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN approver_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN rework_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_control_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_path TEXT;
ALTER TABLE project_tasks ADD COLUMN external_link_ref TEXT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE project_members ADD COLUMN working_timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN training_completion_date DATE;