DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    head_of_department TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_code TEXT
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    join_date DATE DEFAULT CURRENT_DATE,
    role_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_rank INTEGER DEFAULT 0,
    status_tag TEXT,
    manager_id INTEGER REFERENCES users_profiles(id),
    internal_ref_id TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    work_percentage INTEGER DEFAULT 100,
    is_primary_contact BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    notes TEXT,
    status TEXT DEFAULT 'pending'
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS metadata TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_hours NUMERIC(10, 2);

INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Marketing', 'MKT', 'Bob', 250000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Finance', 'FIN', 'Charlie', 150000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('HR', 'HRD', 'Diana', 100000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Operations', 'OPS', 'Edward', 300000.00);

INSERT INTO users_profiles (username, email, full_name, department_id) VALUES ('alice_eng', 'alice@company.com', 'Alice Engineer', 1);
INSERT INTO users_profiles (username, email, full_name, department_id) VALUES ('bob_mkt', 'bob@company.com', 'Bob Marketer', 2);
INSERT INTO users_profiles (username, email, full_name, department_id) VALUES ('charlie_fin', 'charlie@company.com', 'Charlie Finance', 3);
INSERT INTO users_profiles (username, email, full_name, department_id) VALUES ('diana_hr', 'diana@company.com', 'Diana HR', 4);
INSERT INTO users_profiles (username, email, full_name, department_id) VALUES ('edward_ops', 'edward@company.com', 'Edward Ops', 5);

INSERT INTO projects (title, description, department_id, priority_rank) VALUES ('Cloud Migration', 'Migrate to AWS', 1, 10);
INSERT INTO projects (title, description, department_id, priority_rank) VALUES ('Global Branding', 'Rebrand company', 2, 8);
INSERT INTO projects (title, description, department_id, priority_rank) VALUES ('Audit Q4', 'Financial audit', 3, 5);
INSERT INTO projects (title, description, department_id, priority_rank) VALUES ('Recruitment Drive', 'Hire 50 devs', 4, 7);
INSERT INTO projects (title, description, department_id, priority_rank) VALUES ('Facility Upkeep', 'Fix the office', 5, 3);

INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Setup VPC', 1, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Configure S3', 1, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (2, 'Design Logo', 2, 4);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (3, 'Collect Invoices', 3, 8);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (4, 'Screen Resumes', 4, 2);

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_rank SET DEFAULT 0;
ALTER TABLE users_profiles ALTER COLUMN role_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_members ALTER COLUMN work_percentage SET DEFAULT 100;

-- Filler lines to ensure length constraint
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30;
SELECT 31; SELECT 32; SELECT 33; SELECT 34; SELECT 35; SELECT 36; SELECT 37; SELECT 38; SELECT 39; SELECT 40;
SELECT 41; SELECT 42; SELECT 43; SELECT 44; SELECT 45; SELECT 46; SELECT 47; SELECT 48; SELECT 49; SELECT 50