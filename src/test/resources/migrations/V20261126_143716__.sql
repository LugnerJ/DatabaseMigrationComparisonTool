DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier TEXT UNIQUE,
    headquarters_city TEXT,
    employees_count INTEGER DEFAULT 0
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code TEXT,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    status_code INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    project_status TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON organizations TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE users_profiles ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN client_reference TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
INSERT INTO organizations (org_name, tax_identifier, headquarters_city) VALUES ('Global Tech Solutions', 'TAX-998877', 'Berlin');
INSERT INTO departments (org_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, dept_id) VALUES ('jdoe', 'john.doe@tech.com', 'John', 'Doe', 1);
INSERT INTO projects (org_id, project_name, budget_allocated, project_status) VALUES (1, 'Alpha Migration', 150000.00, 'In-Progress');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (1, 1, 'Setup DB', 'Initialize Postgres 16 tables', 20);
INSERT INTO organizations (org_name, tax_identifier, headquarters_city) VALUES ('Legacy Systems Inc', 'TAX-112233', 'London');
INSERT INTO departments (org_id, dept_name, budget) VALUES (2, 'Operations', 300000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, dept_id) VALUES ('asmith', 'alice.smith@legacy.com', 'Alice', 'Smith', 2);
INSERT INTO projects (org_id, project_name, budget_allocated, project_status) VALUES (2, 'Infrastructure Refresh', 75000.00, 'Planning');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (2, 2, 'Server Patching', 'Update OS packages', 10);
INSERT INTO organizations (org_name, tax_identifier, headquarters_city) VALUES ('Cloud Dynamics', 'TAX-445566', 'New York');
INSERT INTO departments (org_id, dept_name, budget) VALUES (3, 'Development', 800000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, dept_id) VALUES ('bwayne', 'bruce.wayne@cloud.com', 'Bruce', 'Wayne', 3);
INSERT INTO projects (org_id, project_name, budget_allocated, project_status) VALUES (3, 'AI Integration', 450000.00, 'Active');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (3, 3, 'Model Training', 'Train neural network', 120);
UPDATE users_profiles SET is_admin = TRUE WHERE username = 'jdoe';
UPDATE projects SET project_status = 'Completed' WHERE project_name = 'Alpha Migration';
UPDATE organizations SET is_active = FALSE WHERE org_name = 'Legacy Systems Inc';
UPDATE project_tasks SET is_completed = TRUE WHERE task_title = 'Setup DB';
UPDATE departments SET budget = 600000.00 WHERE dept_name = 'Engineering';
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'System Admin');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Project Manager');
UPDATE users_profiles SET status_code = 2 WHERE username = 'asmith';
UPDATE projects SET priority_level = 5 WHERE project_name = 'AI Integration';
UPDATE organizations SET employees_count = 150 WHERE org_name = 'Global Tech Solutions';
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'OPS-001' WHERE dept_name = 'Operations';
UPDATE departments SET internal_code = 'DEV-001' WHERE dept_name = 'Development'