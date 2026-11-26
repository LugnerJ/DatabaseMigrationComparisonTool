DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name TEXT,
    last_name TEXT,
    phone_number TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code TEXT NOT NULL UNIQUE,
    head_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'OPEN',
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@org.com', 'Admin', 'Root');
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Cloud Migration', 50000.00, 1);
INSERT INTO tasks (project_id, title) VALUES (1, 'Initial Task');

ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN visibility TEXT DEFAULT 'INTERNAL';
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN kpi_target TEXT;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN budget_center TEXT;

INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_one', 'dev1@org.com', 'Dev', 'One');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_two', 'dev2@org.com', 'Dev', 'Two');
INSERT INTO users (username, email, first_name, last_name) VALUES ('pm_user', 'pm@org.com', 'Project', 'Manager');

UPDATE users SET preferences = 'DARK_MODE' WHERE username = 'admin_user';
UPDATE projects SET methodology = 'AGILE' WHERE project_name = 'Cloud Migration';
UPDATE departments SET capacity = 50 WHERE dept_code = 'ENG';

INSERT INTO department_members (dept_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'DEVELOPER');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration step started.');

ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN seniority TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE departments ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'PLANNING';
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture TEXT;
ALTER TABLE departments ADD COLUMN web_url TEXT;
ALTER TABLE projects ADD COLUMN document_link TEXT;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN milestone TEXT;
ALTER TABLE projects ADD COLUMN phase TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN country TEXT;
ALTER TABLE departments ADD COLUMN city TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE users ADD COLUMN fax TEXT;
ALTER TABLE departments ADD COLUMN fax TEXT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN qa_status TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN skype_id TEXT;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE tasks ADD COLUMN environment TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN twitter_handle TEXT;
ALTER TABLE departments ADD COLUMN state TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN github_username TEXT;
ALTER TABLE departments ADD COLUMN zip_code TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN epic_name TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN linkedin_url TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE users ADD COLUMN status TEXT;
ALTER TABLE departments ADD COLUMN country TEXT;
ALTER TABLE projects ADD COLUMN currency TEXT;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address TEXT;
ALTER TABLE users ADD COLUMN ip_address TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN work_type TEXT;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN issue_type TEXT;
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN secret_question TEXT;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN secret_answer TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN read_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN registration_ip TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_name TEXT;
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN shift_hours TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN test_case_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;
ALTER TABLE task_comments ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE projects ADD COLUMN owner_team TEXT;
ALTER TABLE tasks ADD COLUMN time_spent NUMERIC(10,2) DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1