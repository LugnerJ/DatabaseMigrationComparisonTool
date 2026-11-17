DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    bio TEXT,
    years_experience INTEGER DEFAULT 0,
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN temporary_login_token TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'London');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000.00, 'Tokyo');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'Berlin');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 400000.00, 'San Francisco');

INSERT INTO users (username, email, phone_number, preferred_language) VALUES ('admin_user', 'admin@org.com', '555-0101', 'en');
INSERT INTO users (username, email, phone_number, preferred_language) VALUES ('dev_user', 'dev@org.com', '555-0102', 'en');
INSERT INTO users (username, email, phone_number, preferred_language) VALUES ('hr_user', 'hr@org.com', '555-0103', 'fr');
INSERT INTO users (username, email, phone_number, preferred_language) VALUES ('fin_user', 'fin@org.com', '555-0104', 'de');
INSERT INTO users (username, email, phone_number, preferred_language) VALUES ('ops_user', 'ops@org.com', '555-0105', 'es');

INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Migration Alpha', '2023-01-01', 'active', 50000.00);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('System Upgrade', '2023-02-15', 'planned', 75000.00);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Audit Prep', '2023-03-01', 'active', 20000.00);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Cloud Shift', '2023-04-10', 'on-hold', 120000.00);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Data Cleanup', '2023-05-20', 'completed', 15000.00);

INSERT INTO employee_profiles (user_id, dept_id, bio, job_title, internal_rank) VALUES (1, 1, 'Senior Lead', 'Architect', 10);
INSERT INTO employee_profiles (user_id, dept_id, bio, job_title, internal_rank) VALUES (2, 1, 'Core Developer', 'Software Engineer', 5);
INSERT INTO employee_profiles (user_id, dept_id, bio, job_title, internal_rank) VALUES (3, 2, 'HR Specialist', 'Recruiter', 4);
INSERT INTO employee_profiles (user_id, dept_id, bio, job_title, internal_rank) VALUES (4, 3, 'Financial Analyst', 'Accountant', 6);
INSERT INTO employee_profiles (user_id, dept_id, bio, job_title, internal_rank) VALUES (5, 5, 'Ops Manager', 'Coordinator', 8);

INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_level) VALUES (1, 1, 'Design schema', 40, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_level) VALUES (1, 2, 'Implement migration', 80, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_level) VALUES (2, 2, 'Prepare servers', 20, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_level) VALUES (3, 4, 'Gather receipts', 60, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours, priority_level) VALUES (4, 5, 'Cloud config', 100, 1);

UPDATE projects SET status = 'completed' WHERE project_name = 'Audit Prep';
UPDATE users SET is_active = FALSE WHERE username = 'ops_user';
UPDATE departments SET budget = budget + 5000.00 WHERE dept_name = 'Engineering';
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Design schema';
UPDATE employee_profiles SET internal_rank = internal_rank + 1 WHERE job_title = 'Software Engineer';

ALTER TABLE projects ADD COLUMN priority_label TEXT DEFAULT 'Medium';
ALTER TABLE departments ADD COLUMN head_of_dept TEXT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET priority_label = 'High' WHERE budget_allocated > 100000.00;
UPDATE departments SET head_of_dept = 'Jane Doe' WHERE dept_name = 'Engineering';
UPDATE project_tasks SET is_flagged = TRUE WHERE estimated_hours > 50;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE is_active = TRUE;
UPDATE employee_profiles SET bio = 'Updated bio' WHERE job_title = 'Architect';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Support');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Reviewer');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 1, 'Advisor');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 3, 'Admin');

UPDATE projects SET client_name = 'Global Corp' WHERE project_name = 'Migration Alpha';
UPDATE projects SET client_name = 'Local Co' WHERE project_name = 'System Upgrade';
UPDATE projects SET client_name = 'Finance Corp' WHERE project_name = 'Audit Prep';
UPDATE projects SET client_name = 'Tech Solutions' WHERE project_name = 'Cloud Shift';
UPDATE projects SET client_name = 'Internal' WHERE project_name = 'Data Cleanup';

UPDATE users SET temporary_login_token = 'ABC123XYZ' WHERE username = 'admin_user';
UPDATE users SET temporary_login_token = 'DEF456XYZ' WHERE username = 'dev_user';
UPDATE users SET temporary_login_token = 'GHI789XYZ' WHERE username = 'hr_user';
UPDATE users SET temporary_login_token = 'JKL012XYZ' WHERE username = 'fin_user';
UPDATE users SET temporary_login_token = 'MNO345XYZ' WHERE username = 'ops_user';

ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN code TEXT;
ALTER TABLE employee_profiles ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;

UPDATE project_tasks SET created_by_user_id = 1 WHERE project_id = 1;
UPDATE project_tasks SET created_by_user_id = 2 WHERE project_id = 2;
UPDATE project_tasks SET created_by_user_id = 4 WHERE project_id = 3;
UPDATE project_tasks SET created_by_user_id = 1 WHERE project_id = 4;
UPDATE project_tasks SET created_by_user_id = 5 WHERE project_id = 5;

UPDATE departments SET code = 'ENG' WHERE dept_name = 'Engineering';
UPDATE departments SET code = 'HR' WHERE dept_name = 'Human Resources';
UPDATE departments SET code = 'FIN' WHERE dept_name = 'Finance';
UPDATE departments SET code = 'MKT' WHERE dept_name = 'Marketing';
UPDATE departments SET code = 'OPS' WHERE dept_name = 'Operations';

UPDATE employee_profiles SET access_level = 5 WHERE job_title = 'Architect';
UPDATE employee_profiles SET access_level = 3 WHERE job_title = 'Software Engineer';
UPDATE employee_profiles SET access_level = 2 WHERE job_title = 'Recruiter';
UPDATE employee_profiles SET access_level = 4 WHERE job_title = 'Accountant';
UPDATE employee_profiles SET access_level = 3 WHERE job_title = 'Coordinator';

ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_building_id INTEGER;

UPDATE projects SET project_tags = ARRAY['software', 'migration'] WHERE project_name = 'Migration Alpha';
UPDATE projects SET project_tags = ARRAY['hardware', 'upgrade'] WHERE project_name = 'System Upgrade';
UPDATE projects SET project_tags = ARRAY['compliance'] WHERE project_name = 'Audit Prep';
UPDATE projects SET project_tags = ARRAY['cloud', 'infrastructure'] WHERE project_name = 'Cloud Shift';
UPDATE projects SET project_tags = ARRAY['internal'] WHERE project_name = 'Data Cleanup';

UPDATE project_tasks SET complexity_score = 5 WHERE estimated_hours < 30;
UPDATE project_tasks SET complexity_score = 10 WHERE estimated_hours >= 30;

UPDATE users SET account_locked = TRUE WHERE username = 'ops_user';
UPDATE departments SET active_status = FALSE WHERE code = 'MKT';
UPDATE employee_profiles SET office_building_id = 101 WHERE dept_id = 1;
UPDATE employee_profiles SET office_building_id = 102 WHERE dept_id = 2;
UPDATE employee_profiles SET office_building_id = 103 WHERE dept_id = 3;
UPDATE employee_profiles SET office_building_id = 104 WHERE dept_id = 5;

COMMIT;