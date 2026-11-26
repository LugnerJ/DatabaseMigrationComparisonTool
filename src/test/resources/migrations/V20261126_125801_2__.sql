DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE,
    headquarters_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES user_profiles(id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON company_departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON company_departments TO manager_user;
GRANT ALL PRIVILEGES ON user_profiles TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON project_tasks TO manager_user;
GRANT ALL PRIVILEGES ON task_comments TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS requires_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS public_access BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS subscription_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS home_address TEXT;

INSERT INTO company_departments (name, internal_code, headquarters_location) VALUES ('Engineering', 'ENG-01', 'North Tower');
INSERT INTO company_departments (name, internal_code, headquarters_location) VALUES ('Marketing', 'MKT-02', 'South Wing');
INSERT INTO company_departments (name, internal_code, headquarters_location) VALUES ('Finance', 'FIN-03', 'Main Building');
INSERT INTO company_departments (name, internal_code, headquarters_location) VALUES ('Human Resources', 'HR-04', 'Annex B');
INSERT INTO company_departments (name, internal_code, headquarters_location) VALUES ('Legal', 'LEG-05', 'Main Building');

INSERT INTO user_profiles (username, email, department_id, job_title) VALUES ('admin_user', 'admin@example.com', 1, 'Systems Architect');
INSERT INTO user_profiles (username, email, department_id, job_title) VALUES ('staff_user', 'staff@example.com', 2, 'Content Creator');

INSERT INTO projects (title, description, budget_limit, status) VALUES ('Cloud Migration', 'Moving internal servers to AWS', 50000.00, 'in-progress');
INSERT INTO projects (title, description, budget_limit, status) VALUES ('Marketing Overhaul', 'Rebranding campaign', 25000.00, 'planning');
INSERT INTO projects (title, description, budget_limit, status) VALUES ('Annual Audit', 'Financial compliance check', 10000.00, 'scheduled');
INSERT INTO projects (title, description, budget_limit, status) VALUES ('Employee Portal', 'New HR management tool', 15000.00, 'in-progress');
INSERT INTO projects (title, description, budget_limit, status) VALUES ('Legal Review', 'Contract documentation audit', 5000.00, 'pending');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level) VALUES (1, 1, 'Provision AWS accounts', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level) VALUES (1, 2, 'Export database backups', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level) VALUES (2, 2, 'Design new landing page', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level) VALUES (4, 1, 'Draft employee survey', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority_level) VALUES (5, 1, 'Scan physical documents', 4);