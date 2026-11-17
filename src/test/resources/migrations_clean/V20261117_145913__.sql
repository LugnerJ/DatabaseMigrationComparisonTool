DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget NUMERIC(15, 2),
    manager_id INT,
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    department_id INT REFERENCES departments(id),
    role TEXT DEFAULT 'staff',
    status TEXT DEFAULT 'pending',
    hire_date DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    salary INT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    skills TEXT[],
    profile_summary TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    priority INT,
    owner_id INT REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    estimated_hours INT,
    actual_hours INT,
    project_status TEXT,
    notes TEXT,
    client_name TEXT,
    external_reference TEXT,
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INT,
    priority_code TEXT,
    progress_percentage INT DEFAULT 0,
    tags TEXT[],
    review_required BOOLEAN DEFAULT FALSE,
    category TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edited_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INT,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    internal_notes TEXT
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks, task_comments TO app_user;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building C', 100000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Finance', 'FIN', 'Building E', 150000.00);

INSERT INTO users (username, email, full_name, department_id, role, salary) VALUES ('jdoe', 'jdoe@example.com', 'John Doe', 1, 'lead', 90000);
INSERT INTO users (username, email, full_name, department_id, role, salary) VALUES ('asmith', 'asmith@example.com', 'Alice Smith', 1, 'staff', 75000);
INSERT INTO users (username, email, full_name, department_id, role, salary) VALUES ('bwilson', 'bwilson@example.com', 'Bob Wilson', 2, 'manager', 85000);

INSERT INTO projects (title, priority, owner_id, project_status, client_name) VALUES ('Alpha System', 1, 1, 'active', 'Acme Corp');
INSERT INTO projects (title, priority, owner_id, project_status, client_name) VALUES ('Beta Platform', 2, 3, 'planned', 'Globex');
INSERT INTO projects (title, priority, owner_id, project_status, client_name) VALUES ('Gamma Portal', 3, 1, 'in-progress', 'Soylent Corp');

INSERT INTO tasks (project_id, task_name, assigned_to, complexity_level, category) VALUES (1, 'Database Schema', 1, 5, 'Backend');
INSERT INTO tasks (project_id, task_name, assigned_to, complexity_level, category) VALUES (1, 'UI Design', 2, 3, 'Frontend');
INSERT INTO tasks (project_id, task_name, assigned_to, complexity_level, category) VALUES (2, 'Market Analysis', 3, 4, 'Research');

ALTER TABLE users ADD COLUMN age INT;
ALTER TABLE users ADD COLUMN gender TEXT;
ALTER TABLE users ADD COLUMN nationality TEXT;
ALTER TABLE users ADD COLUMN years_of_experience INT;
ALTER TABLE users ADD COLUMN current_project_id INT REFERENCES projects(id);
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN work_phone TEXT;
ALTER TABLE users ADD COLUMN home_phone TEXT;
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN subscription_type TEXT;
ALTER TABLE users ADD COLUMN last_promotion_date DATE;
ALTER TABLE users ADD COLUMN certification_level TEXT;
ALTER TABLE users ADD COLUMN training_status TEXT;
ALTER TABLE users ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN currency TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE projects ADD COLUMN compliance_level TEXT;
ALTER TABLE projects ADD COLUMN risk_rating TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN tax_code TEXT;
ALTER TABLE projects ADD COLUMN invoice_contact TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE projects ADD COLUMN setup_date DATE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;

ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN impact_score INT;
ALTER TABLE tasks ADD COLUMN effort_estimate INT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deployment_environment TEXT;
ALTER TABLE tasks ADD COLUMN git_branch_name TEXT;
ALTER TABLE tasks ADD COLUMN jira_ticket_id TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN actual_effort INT;
ALTER TABLE tasks ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sign_off_date DATE;
ALTER TABLE tasks ADD COLUMN technical_debt_level INT;
ALTER TABLE tasks ADD COLUMN requirement_ref TEXT;
ALTER TABLE tasks ADD COLUMN review_comments TEXT;