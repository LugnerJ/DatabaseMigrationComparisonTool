DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT,
    bio TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    meta_info TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'pending',
    effort_estimate INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_admin;

GRANT SELECT ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT ON task_assignments TO app_user;
GRANT SELECT ON project_memberships TO app_user;

ALTER TABLE users ADD COLUMN department_code TEXT DEFAULT 'GEN';
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE projects ADD COLUMN visibility_level INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN source_repository TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_logged_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE task_assignments ADD COLUMN skill_required TEXT;
ALTER TABLE task_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_assignments ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE project_memberships ADD COLUMN invite_token TEXT;
ALTER TABLE project_memberships ADD COLUMN approved_by INTEGER;
ALTER TABLE project_memberships ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_memberships ADD COLUMN invite_notes TEXT;
ALTER TABLE project_memberships ADD COLUMN auto_join_flag BOOLEAN;
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_memberships ALTER COLUMN access_level SET DATA TYPE VARCHAR(50);
ALTER TABLE task_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN slack_id TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_number TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_reviewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN review_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id TEXT;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN seniority_level TEXT;
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_assignments ADD COLUMN feedback_comments TEXT;
ALTER TABLE task_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN cert_id TEXT;
ALTER TABLE project_memberships ADD COLUMN department_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN cost_center_code TEXT;
ALTER TABLE project_memberships ADD COLUMN billing_rate_hourly NUMERIC(10,2);
ALTER TABLE project_memberships ADD COLUMN work_arrangement TEXT;
ALTER TABLE project_memberships ADD COLUMN clearance_level TEXT;