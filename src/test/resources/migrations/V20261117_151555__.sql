DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT,
    last_name TEXT,
    employment_date DATE,
    salary_grade INTEGER,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    lead_user_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;

ALTER TABLE users_profiles ADD COLUMN phone_number TEXT;
ALTER TABLE users_profiles ADD COLUMN address TEXT;
ALTER TABLE users_profiles ADD COLUMN city TEXT;
ALTER TABLE users_profiles ADD COLUMN country TEXT;
ALTER TABLE users_profiles ADD COLUMN zip_code TEXT;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead TEXT;

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_name TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;

ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN attachment_reference TEXT;

ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_location TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type TEXT;

INSERT INTO departments (name, code, budget, internal_notes) VALUES ('Engineering', 'ENG-001', 5000000.00, 'Primary tech division');
INSERT INTO departments (name, code, budget, internal_notes) VALUES ('Human Resources', 'HR-001', 1200000.00, 'Staff and recruitment');
INSERT INTO departments (name, code, budget, internal_notes) VALUES ('Marketing', 'MKT-001', 2500000.00, 'Public relations and ads');
INSERT INTO departments (name, code, budget, internal_notes) VALUES ('Finance', 'FIN-001', 3000000.00, 'Accounting and audit');
INSERT INTO departments (name, code, budget, internal_notes) VALUES ('Operations', 'OPS-001', 4000000.00, 'Logistics and supply chain');

INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('jdoe', 'john@example.com', 1, 'John', 'Doe');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('asmith', 'alice@example.com', 1, 'Alice', 'Smith');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('bwayne', 'bruce@example.com', 2, 'Bruce', 'Wayne');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('ckent', 'clark@example.com', 3, 'Clark', 'Kent');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('dprince', 'diana@example.com', 4, 'Diana', 'Prince');

INSERT INTO projects (project_name, lead_user_id, start_date, status, priority) VALUES ('Apollo', 1, '2023-01-01', 'active', 1);
INSERT INTO projects (project_name, lead_user_id, start_date, status, priority) VALUES ('Zenith', 2, '2023-06-01', 'active', 2);
INSERT INTO projects (project_name, lead_user_id, start_date, status, priority) VALUES ('Orion', 3, '2023-09-01', 'planned', 3);
INSERT INTO projects (project_name, lead_user_id, start_date, status, priority) VALUES ('Titan', 4, '2023-10-01', 'planned', 2);
INSERT INTO projects (project_name, lead_user_id, start_date, status, priority) VALUES ('Atlas', 5, '2023-11-01', 'active', 1);

INSERT INTO project_tasks (project_id, title, description, assigned_user_id, due_date) VALUES (1, 'Setup DB', 'Initialize Postgres', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, due_date) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-02-15');
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, due_date) VALUES (2, 'UI Mockups', 'Sketch designs', 3, '2023-07-01');
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, due_date) VALUES (3, 'Security Audit', 'Review code', 4, '2023-10-01');
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, due_date) VALUES (5, 'Deployment', 'Release phase', 5, '2023-12-01');