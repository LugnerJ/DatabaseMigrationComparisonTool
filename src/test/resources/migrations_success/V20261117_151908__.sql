DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    category_id INTEGER REFERENCES categories(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_table VARCHAR(100),
    entity_id INTEGER,
    performed_by INTEGER REFERENCES users_profiles(user_id),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

ALTER TABLE projects ADD COLUMN version_hash VARCHAR(64);
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE categories ADD COLUMN slug VARCHAR(100);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN auth_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE categories ADD COLUMN parent_id INTEGER REFERENCES categories(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE categories ADD COLUMN display_color VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE categories ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN resource_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN signature VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE system_audit_logs ADD COLUMN device_info VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(5);
ALTER TABLE categories ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN reassign_count INTEGER DEFAULT 0;
ALTER TABLE system_audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN custom_meta_data VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE task_comments ADD COLUMN original_content TEXT;
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE categories ADD COLUMN legacy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN delegation_reason TEXT;
ALTER TABLE system_audit_logs ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE categories ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sensitivity_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE categories ADD COLUMN group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_audit_logs ADD COLUMN api_version VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN city VARCHAR(100);
ALTER TABLE categories ADD COLUMN sub_category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN formatted_text BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN auto_approve BOOLEAN DEFAULT TRUE;
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(64);
ALTER TABLE users_profiles ADD COLUMN work_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN state_province VARCHAR(100);
ALTER TABLE categories ADD COLUMN access_role_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN client_side_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN force_reassignment BOOLEAN DEFAULT FALSE;
ALTER TABLE system_audit_logs ADD COLUMN trace_id VARCHAR(64);
ALTER TABLE users_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE categories ADD COLUMN mapping_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN integration_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_notified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_audit_logs ADD COLUMN error_code VARCHAR(50)