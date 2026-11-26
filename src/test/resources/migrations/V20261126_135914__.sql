DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    effort_estimate INTEGER,
    actual_effort INTEGER,
    category VARCHAR(100),
    notes TEXT,
    archived BOOLEAN DEFAULT FALSE,
    sequence_number INTEGER,
    version_tag VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

INSERT INTO users (username, email, user_role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (title, description, status) VALUES ('Migration Project', 'Database schema migration', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initialize DB', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Test Users', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secure Permissions', 'pending');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE users ADD COLUMN sso_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN contract_expiry DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN work_hours_start TIME;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE users ADD COLUMN work_hours_end TIME;
ALTER TABLE projects ADD COLUMN folder_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE projects ADD COLUMN team_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;