DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    internal_code UUID DEFAULT gen_random_uuid(),
    preference_settings TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_id INTEGER,
    owner_id INTEGER REFERENCES users_system(user_id),
    priority_rank INTEGER DEFAULT 0,
    description TEXT,
    meta_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    task_details TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS profile_bio TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_status VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_question TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_path TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS review_cycle_days INTEGER;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS software_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(100);

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating DECIMAL(3, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS shift_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certifications TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS total_logged_hours INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS equipment_assigned TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_lead_assignment VARCHAR(100);

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, start_date) VALUES ('Alpha migration', CURRENT_DATE);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Initial setup', 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO analyst_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;

ALTER TABLE users_system ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

UPDATE users_system SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;

COMMIT;