DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT SELECT ON TABLE users TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_members TO app_readonly;
GRANT SELECT ON TABLE project_tasks TO app_readonly;
GRANT SELECT ON TABLE task_comments TO app_readonly;
GRANT SELECT ON TABLE project_assignments TO app_readonly;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Administrator');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha', 'Primary Project', 50000.00);
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Beta', 'Secondary Project', 25000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Setup Database', 3, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Review Requirements', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (2, 1, 'Design UI', 1, 'Pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting database initialization');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Analyzing constraints');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Creating wireframes');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_tag TEXT;
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(50);
ALTER TABLE task_comments ALTER COLUMN content SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_members ALTER COLUMN role_name SET DATA TYPE VARCHAR(50);
ALTER TABLE project_assignments ALTER COLUMN skill_tag SET DATA TYPE VARCHAR(50);
INSERT INTO users (username, email, first_name, last_name) VALUES ('user_two', 'user2@example.com', 'Jane', 'Doe');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (2, 'Gamma', 'Third Project', 10000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (3, 2, 'Research', 1, 'Open');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 2, 'Initial research phase started');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 2, 'Manager');
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 2);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_type TEXT;
ALTER TABLE projects ADD COLUMN source_repository TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE users ADD COLUMN preferences_json_backup TEXT;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status TEXT;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_logged_minutes INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_token VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN primary_contact_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_cycle_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_cost_basis NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN regional_office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bug_tracking_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN sub_task_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN authentication_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN architectural_layer VARCHAR(20);
ALTER TABLE project_members ADD COLUMN onboarding_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_note VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_capacity_requirement INTEGER;
ALTER TABLE project_tasks ADD COLUMN integration_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN custom_metadata_string VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN activity_log_summary VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_date DATE;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE users ADD COLUMN ip_address_whitelist TEXT;
ALTER TABLE projects ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN client_priority_score INTEGER;
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN status_tracking_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_requirement_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN citation_link VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(50)