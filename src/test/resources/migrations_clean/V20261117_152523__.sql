DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporter_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    head_of_department TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    full_name TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences TEXT
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_title TEXT,
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    status TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    priority INTEGER,
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES users(id),
    body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    member_id INTEGER REFERENCES team_members(id),
    PRIMARY KEY (project_id, member_id)
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON users TO service_admin;
GRANT SELECT, INSERT, UPDATE ON team_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_admin;
GRANT SELECT ON departments TO reporter_user;
GRANT SELECT ON users TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON tasks TO reporter_user;
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Human Resources', 'HR', 'Bob Jones', 100000.00);
INSERT INTO users (username, email, department_id, full_name, is_admin) VALUES ('jdoe', 'jdoe@example.com', 1, 'John Doe', true);
INSERT INTO users (username, email, department_id, full_name, is_admin) VALUES ('asmith', 'asmith@example.com', 1, 'Alice Smith', false);
INSERT INTO projects (name, description, status) VALUES ('Cloud Migration', 'Moving legacy systems to the cloud', 'In Progress');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Refactoring', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Documentation', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 1, 30);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Auth Implementation', 2, 50);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'CI/CD Pipeline Setup', 3, 25);
INSERT INTO task_comments (task_id, commenter_id, body) VALUES (1, 1, 'Started working on schema changes.');
INSERT INTO task_comments (task_id, commenter_id, body) VALUES (1, 2, 'Ensure all constraints are documented.');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_email TEXT;
ALTER TABLE team_members ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN completed_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE team_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN nickname TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER REFERENCES users(id);
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE team_members ADD COLUMN full_time_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE team_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_reference TEXT;
ALTER TABLE users ADD COLUMN access_token TEXT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE team_members ADD COLUMN skill_set TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN audit_compliance_check BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE departments ADD COLUMN secondary_head_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN custom_tags TEXT;
ALTER TABLE team_members ADD COLUMN payroll_id TEXT;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE users ADD COLUMN last_ip_address TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE team_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_payload TEXT;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN access_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN reference_url TEXT;
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE task_comments ADD COLUMN deleted_flag BOOLEAN;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN timezone TEXT;
ALTER TABLE tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE team_members ADD COLUMN contract_type TEXT;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN;
ALTER TABLE users ADD COLUMN account_status TEXT;
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE departments ADD COLUMN public_facing_name TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE team_members ADD COLUMN office_desk_id TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN security_level TEXT;
ALTER TABLE departments ADD COLUMN data_classification_level TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE team_members ADD COLUMN language_proficiencies TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN financial_reporting_id TEXT;
ALTER TABLE departments ADD COLUMN risk_assessment_rating TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE team_members ADD COLUMN working_hours_pattern TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_size_kb INTEGER;
ALTER TABLE users ADD COLUMN last_active_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN facility_code TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE team_members ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN encryption_key_id TEXT;