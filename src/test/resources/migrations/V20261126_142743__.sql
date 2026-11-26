DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES company_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_rating INTEGER DEFAULT 0,
    project_code VARCHAR(50) UNIQUE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES company_users(user_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES company_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_weight INTEGER,
    review_status VARCHAR(50) DEFAULT 'pending'
);
GRANT SELECT, INSERT, UPDATE ON company_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON company_users TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO company_users (username, email, full_name, access_level) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 10);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO projects (project_name, dept_id, project_code, priority_rating) VALUES ('Cloud Migration', 1, 'ENG-001', 5);
INSERT INTO projects (project_name, dept_id, project_code, priority_rating) VALUES ('Brand Refresh', 2, 'MKT-001', 3);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Schema Design', 'Design new database structure', 40);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Migration Scripting', 'Write migration procedures', 80);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Logo Design', 'Create new vector assets', 120);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Campaign Planning', 'Outline marketing strategy', 60);
ALTER TABLE company_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE company_users ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_count INTEGER;
INSERT INTO company_users (username, email, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Developer One');
INSERT INTO company_users (username, email, full_name) VALUES ('dev_two', 'dev2@corp.com', 'Developer Two');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'QA Review', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Social Media Setup', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Ad Campaign Creation', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Client Feedback', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Audit', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Tuning', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Press Release', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Website Update', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deployment', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Post Mortem', 5);
ALTER TABLE company_users ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS website_url VARCHAR(255);
INSERT INTO company_users (username, email, full_name) VALUES ('manager_a', 'managerA@corp.com', 'Manager A');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 4, 'Project Lead');
UPDATE company_users SET access_level = 5 WHERE username = 'manager_a';
UPDATE projects SET complexity_level = 'High' WHERE project_code = 'ENG-001';
UPDATE projects SET complexity_level = 'Medium' WHERE project_code = 'MKT-001';
UPDATE project_tasks SET category = 'Development' WHERE task_name LIKE '%Design%';
UPDATE project_tasks SET category = 'Management' WHERE task_name LIKE '%Planning%';
UPDATE project_tasks SET category = 'QA' WHERE task_name = 'Testing';
UPDATE project_tasks SET category = 'QA' WHERE task_name = 'QA Review';
UPDATE project_tasks SET category = 'Security' WHERE task_name = 'Security Audit';
UPDATE project_tasks SET category = 'Operations' WHERE task_name = 'Deployment';
UPDATE project_tasks SET category = 'Marketing' WHERE project_id = 2;
UPDATE project_tasks SET category = 'Development' WHERE category IS NULL;
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
INSERT INTO company_users (username, email, full_name) VALUES ('analyst_user', 'analyst@corp.com', 'Analyst User');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 5, 'Analyst');
UPDATE company_users SET bio = 'Senior Data Analyst' WHERE username = 'analyst_user';
UPDATE projects SET objective = 'Modernize cloud infrastructure' WHERE project_code = 'ENG-001';
UPDATE projects SET objective = 'Rebrand the corporate identity' WHERE project_code = 'MKT-001';
UPDATE departments SET head_count = 20 WHERE dept_name = 'Engineering';
UPDATE departments SET head_count = 15 WHERE dept_name = 'Marketing';
UPDATE departments SET region = 'North America' WHERE dept_name = 'Engineering';
UPDATE departments SET region = 'EMEA' WHERE dept_name = 'Marketing';
UPDATE departments SET website_url = 'https://eng.corp.com' WHERE dept_name = 'Engineering';
UPDATE departments SET website_url = 'https://mkt.corp.com' WHERE dept_name = 'Marketing';
UPDATE projects SET internal_notes = 'High priority tasking' WHERE project_code = 'ENG-001';
UPDATE projects SET internal_notes = 'Budget constrained' WHERE project_code = 'MKT-001';
ALTER TABLE company_users ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_estimated_cost NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
UPDATE projects SET total_estimated_cost = 150000.00 WHERE project_code = 'ENG-001';
UPDATE projects SET total_estimated_cost = 75000.00 WHERE project_code = 'MKT-001';
UPDATE project_members SET active_flag = TRUE WHERE role_description IS NOT NULL;
INSERT INTO company_users (username, email, full_name) VALUES ('intern_user', 'intern@corp.com', 'Intern User');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 6, 'Junior Assistant');
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER REFERENCES company_users(user_id);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE project_tasks SET created_by = 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT;
UPDATE projects SET tags = 'infrastructure,cloud,migration' WHERE project_code = 'ENG-001';
UPDATE projects SET tags = 'marketing,brand,creative' WHERE project_code = 'MKT-001';
ALTER TABLE company_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
UPDATE company_users SET preferred_language = 'en_US' WHERE username = 'admin_user';
UPDATE company_users SET preferred_language = 'en_GB' WHERE username != 'admin_user';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
UPDATE project_tasks SET sprint_number = 1 WHERE project_id = 1;
UPDATE project_tasks SET sprint_number = 2 WHERE project_id = 2;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_remote = TRUE WHERE dept_name = 'Marketing';
UPDATE departments SET is_remote = FALSE WHERE dept_name = 'Engineering';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
UPDATE projects SET risk_factor = 2 WHERE project_code = 'ENG-001';
UPDATE projects SET risk_factor = 1 WHERE project_code = 'MKT-001'