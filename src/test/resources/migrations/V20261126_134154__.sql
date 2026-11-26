DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analytics_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score FLOAT,
    completion_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_user;
INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Initial Project', 'System migration task', 1, 5000.00, 'in-progress');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Database Schema Setup', 1, 1, 10, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'User Authentication Logic', 1, 1, 20, 80);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Integration Testing', 1, 2, 15, 50);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Security Review', 1, 1, 5, 0);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Performance Tuning', 1, 2, 8, 0);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Documentation Generation', 1, 3, 4, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'API Gateway Deployment', 1, 1, 12, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Frontend Refactoring', 1, 2, 25, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Logging Implementation', 1, 2, 6, 90);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Backup Strategy Setup', 1, 1, 4, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Monitoring Setup', 1, 1, 7, 75);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Email Service Configuration', 1, 3, 3, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Cache Layer Initialization', 1, 2, 9, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Dependency Update', 1, 3, 2, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Docker Containerization', 1, 1, 10, 60);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'CI/CD Pipeline Creation', 1, 1, 14, 50);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Load Balancer Config', 1, 1, 5, 0);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'SSL Certificate Installation', 1, 1, 2, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Database Indexing', 1, 2, 5, 80);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'User Feedback Analysis', 1, 3, 10, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Compliance Check', 1, 1, 5, 0);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Localization Support', 1, 3, 15, 0);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Data Archiving', 1, 2, 8, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Mobile Responsive Test', 1, 2, 12, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours, completion_percentage) VALUES (1, 'Analytics Dashboard', 1, 2, 20, 0);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_members ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environments TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN server_node VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN scheduled_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN public_profile BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN icebox_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN dev_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN business_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN customer_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN support_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sla_hours INTEGER;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_multiplier FLOAT DEFAULT 1.0;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN social_media_link TEXT;
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_passed_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_tests_link TEXT;
ALTER TABLE project_tasks ADD COLUMN manual_test_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN static_analysis_link TEXT;
ALTER TABLE project_tasks ADD COLUMN performance_benchmark_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage FLOAT;
ALTER TABLE project_tasks ADD COLUMN dev_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN monitoring_alerts_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER DEFAULT 30;
ALTER TABLE project_tasks ADD COLUMN backup_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN security_policy_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_dependency_source VARCHAR(100)