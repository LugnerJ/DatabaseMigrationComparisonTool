DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'Admin User', 'IT');
INSERT INTO projects (name, description, manager_id, budget, status) VALUES ('Project Alpha', 'Development of new Core API', 1, 50000.00, 'OPEN');
INSERT INTO project_tasks (project_id, title, description, priority, status) VALUES (1, 'Setup DB', 'Initialize database schema', 1, 'IN_PROGRESS');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN authentication_key TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_ref TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE project_assignments ADD COLUMN time_spent_hours INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN storage_bucket TEXT;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_name TEXT;
ALTER TABLE users ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN evaluation_score INTEGER;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle TEXT;
ALTER TABLE project_tasks ADD COLUMN source_code_ref TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN certification_id INTEGER;
ALTER TABLE users ADD COLUMN status_message TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code TEXT;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE users ADD COLUMN salary_bracket TEXT;
ALTER TABLE projects ADD COLUMN access_token TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN personal_email TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN contract_id INTEGER;
ALTER TABLE users ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN external_id TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_level INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_phase TEXT;
ALTER TABLE users ADD COLUMN passport_number TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN secondary_role TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN task_order INTEGER;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE projects ADD COLUMN project_owner TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_logic TEXT;
ALTER TABLE project_members ADD COLUMN reporting_line TEXT;
ALTER TABLE users ADD COLUMN gender TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window TEXT;
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN milestone_id INTEGER;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN reporting_template TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_dependency TEXT;
ALTER TABLE project_members ADD COLUMN department_access TEXT;
ALTER TABLE users ADD COLUMN skill_tags TEXT;
ALTER TABLE projects ADD COLUMN contract_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE users ADD COLUMN employment_status TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN last_access_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env TEXT;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_ref TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_type TEXT;
ALTER TABLE users ADD COLUMN manager_employee_id TEXT;
ALTER TABLE projects ADD COLUMN board_type TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_name TEXT;
ALTER TABLE project_members ADD COLUMN access_expiry DATE;
ALTER TABLE users ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN signature_data TEXT;
ALTER TABLE projects ADD COLUMN project_guid UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN task_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE task_comments ADD COLUMN comment_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE project_assignments ADD COLUMN assignment_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE project_members ADD COLUMN member_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE users ADD COLUMN user_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE