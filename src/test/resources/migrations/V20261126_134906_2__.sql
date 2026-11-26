DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT,
    bio TEXT,
    rank_level INTEGER DEFAULT 1,
    department_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority_score INTEGER,
    organization_unit VARCHAR(100),
    internal_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT[],
    estimated_hours INTEGER,
    severity_level VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by INTEGER REFERENCES users(id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    raw_payload TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.internal', 'System Administrator');
INSERT INTO projects (project_name, internal_code, status) VALUES ('Migration Alpha', 'P001', 'active');
INSERT INTO projects (project_name, internal_code, status) VALUES ('Beta Release', 'P002', 'pending');
INSERT INTO projects (project_name, internal_code, status) VALUES ('Gamma cleanup', 'P003', 'on-hold');
INSERT INTO projects (project_name, internal_code, status) VALUES ('Delta integration', 'P004', 'planned');
INSERT INTO projects (project_name, internal_code, status) VALUES ('Epsilon research', 'P005', 'active');
INSERT INTO tasks (title, project_id, severity_level) VALUES ('Setup db schema', 1, 'high');
INSERT INTO tasks (title, project_id, severity_level) VALUES ('Write migrations', 1, 'medium');
INSERT INTO tasks (title, project_id, severity_level) VALUES ('Test connectivity', 1, 'low');
INSERT INTO tasks (title, project_id, severity_level) VALUES ('Review logs', 2, 'high');
INSERT INTO tasks (title, project_id, severity_level) VALUES ('Update docs', 2, 'medium');
INSERT INTO tasks (title, project_id, severity_level) VALUES ('Cleanup workspace', 3, 'low');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initialization phase started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Schema created successfully');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('users', 'CREATE', 1);
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'CREATE', 1);
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'CREATE', 1);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE users ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN archival_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN site_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN log_entry_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automated_test_result TEXT;
ALTER TABLE users ADD COLUMN timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN developer_notes TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_retention_period_years INTEGER;
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN performance_impact_notes TEXT;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN supply_chain_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN ui_component_id VARCHAR(100);
ALTER TABLE users ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN tax_jurisdiction VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN sabbatical_start_date DATE;
ALTER TABLE projects ADD COLUMN regulatory_body_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN api_endpoint_name VARCHAR(255);
ALTER TABLE users ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE users ADD COLUMN equipment_assignment_list TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE users ADD COLUMN termination_reason_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE users ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN partner_vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN module_name VARCHAR(100)