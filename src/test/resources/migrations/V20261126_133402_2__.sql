DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_id TEXT UNIQUE NOT NULL,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    hq_city TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    bio TEXT,
    avatar_url TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    project_name TEXT NOT NULL,
    deadline DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO companies (name, tax_id, hq_city) VALUES ('Tech Corp', 'TX-998877', 'Berlin');
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@tech.com');
INSERT INTO company_departments (company_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO projects (dept_id, project_name, priority) VALUES (1, 'Cloud Migration', 2);
INSERT INTO project_tasks (project_id, task_description, completed) VALUES (1, 'Setup Database', TRUE);
INSERT INTO project_tasks (project_id, task_description, completed) VALUES (1, 'Migrate Users', FALSE);

ALTER TABLE companies ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE application_users ADD COLUMN password_hash TEXT DEFAULT 'hashed';
ALTER TABLE projects ADD COLUMN project_lead TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT DEFAULT 'MEDIUM';
ALTER TABLE user_profiles ADD COLUMN internal_code TEXT;

CREATE INDEX idx_company_name ON companies(name);
CREATE INDEX idx_user_email ON application_users(email);
CREATE INDEX idx_project_deadline ON projects(deadline);
CREATE INDEX idx_task_completed ON project_tasks(completed);

INSERT INTO company_departments (company_id, dept_name, budget) VALUES (1, 'Marketing', 200000.00);
INSERT INTO company_departments (company_id, dept_name, budget) VALUES (1, 'HR', 100000.00);
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@tech.com');
INSERT INTO projects (dept_id, project_name, priority) VALUES (2, 'Branding', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');

UPDATE projects SET project_lead = 'John Doe' WHERE project_name = 'Cloud Migration';
UPDATE projects SET project_lead = 'Jane Smith' WHERE project_name = 'Branding';

INSERT INTO user_profiles (user_id, bio, internal_code) VALUES (1, 'Main Admin', 'ADM-001');
INSERT INTO user_profiles (user_id, bio, internal_code) VALUES (2, 'Junior Dev', 'DEV-001');

ALTER TABLE companies RENAME COLUMN hq_city TO headquarter_city;
ALTER TABLE project_tasks RENAME COLUMN task_description TO title;

INSERT INTO project_tasks (project_id, title, completed) VALUES (1, 'Optimization', FALSE);
INSERT INTO project_tasks (project_id, title, completed) VALUES (2, 'Social Campaign', FALSE);

UPDATE application_users SET is_admin = TRUE WHERE username = 'admin_user';

-- End of migration script sequence