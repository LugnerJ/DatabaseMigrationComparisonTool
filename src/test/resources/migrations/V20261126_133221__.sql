DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS service_app;
CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES users_auth(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    completion_percentage INTEGER DEFAULT 0
);
CREATE ROLE service_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users_auth TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users_auth (username, hashed_password, email) VALUES ('admin_user', 'crypt_pass_01', 'admin@corp.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha Project', 'Initial development', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB', 10.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Schema', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Auth', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Design', 25.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Audit', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Testing', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'CI/CD Pipeline', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 40.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UI Components', 30.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Mobile Integration', 45.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Offline Sync', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Logging System', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Error Tracking', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cloud Deployment', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Domain Setup', 2.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'DNS Config', 1.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'CDN Setup', 3.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Strategy', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Disaster Recovery', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Vendor Management', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Stakeholder Briefing', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Financial Review', 6.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Risk Assessment', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Change Control', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Resource Planning', 7.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Communication Plan', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Quality Assurance', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Training', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Post-Launch Review', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Legacy Migration', 50.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Scrubbing', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Validation', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'ETL Setup', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Monitoring Setup', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Alerting Config', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Server Hardening', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'SSL Config', 2.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Firewall Rules', 3.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Patch Management', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Testing', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Test', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'System Test', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UAT Coordination', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment Script', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Rollback Plan', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Training Manuals', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Support Desk Prep', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Go-Live Prep', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Production Handover', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Project Closure', 5.0);
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users_auth(id);
ALTER TABLE users_auth ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users_auth ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachments_path VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN security_question_id INTEGER;
ALTER TABLE projects ADD COLUMN q1_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN q2_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE users_auth ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN q3_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE users_auth ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN q4_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE users_auth ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours NUMERIC(10,2);
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_logged_hours NUMERIC(10,2) DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN manager_id INTEGER REFERENCES users_auth(id);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users_auth(id);
ALTER TABLE users_auth ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER REFERENCES users_auth(id)