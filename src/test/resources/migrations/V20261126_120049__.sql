DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    bio TEXT,
    birth_date DATE,
    salary INTEGER,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO user_profiles (username, email, dept_id, salary) VALUES ('alice_dev', 'alice@company.com', 1, 95000);
INSERT INTO user_profiles (username, email, dept_id, salary) VALUES ('bob_hr', 'bob@company.com', 2, 60000);
INSERT INTO user_profiles (username, email, dept_id, salary) VALUES ('charlie_mkt', 'charlie@company.com', 3, 65000);
INSERT INTO user_profiles (username, email, dept_id, salary) VALUES ('diana_fin', 'diana@company.com', 4, 80000);
INSERT INTO user_profiles (username, email, dept_id, salary) VALUES ('edward_ops', 'edward@company.com', 5, 75000);

INSERT INTO projects (name, manager_id, budget, status) VALUES ('Cloud Migration', 1, 500000.00, 'IN_PROGRESS');
INSERT INTO projects (name, manager_id, budget, status) VALUES ('Hiring Drive', 2, 20000.00, 'PLANNED');
INSERT INTO projects (name, manager_id, budget, status) VALUES ('Q4 Campaign', 3, 150000.00, 'COMPLETED');
INSERT INTO projects (name, manager_id, budget, status) VALUES ('Audit 2024', 4, 30000.00, 'IN_PROGRESS');
INSERT INTO projects (name, manager_id, budget, status) VALUES ('System Upgrade', 5, 200000.00, 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refactor Auth Module', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Sharding', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'K8s Deployment', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Review Resumes', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Schedule Interviews', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Ad Spend Analysis', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Launch Campaign', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Verify Ledgers', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Tax Filing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Update Servers', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Monitor Downtime', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Patch Security', 1);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'London');
INSERT INTO user_profiles (username, email, hire_date) VALUES ('frank_sales', 'frank@company.com', '2023-01-15');
INSERT INTO projects (name, budget) VALUES ('Sales Portal', 450000.00);
INSERT INTO project_tasks (title, priority) VALUES ('CRM Integration', 1);
INSERT INTO project_members (role_name) VALUES ('Lead Developer');

ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE projects RENAME COLUMN name TO project_title;
ALTER TABLE user_profiles RENAME COLUMN email TO contact_email;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_members RENAME COLUMN role_name TO job_function;

UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE projects SET project_lead = 'Default Manager' WHERE project_lead IS NULL;
UPDATE departments SET budget_cap = 1000000.00 WHERE department_name = 'Engineering';
UPDATE user_profiles SET phone_number = '555-0101' WHERE username = 'alice_dev';
UPDATE project_members SET hours_allocated = 20 WHERE id > 0;

ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (department_name, code, region) VALUES ('IT', 'IT_01', 'Global');
INSERT INTO user_profiles (username, contact_email) VALUES ('admin_user', 'admin@sys.local');
INSERT INTO projects (project_title, budget) VALUES ('Infrastructure', 900000.00);
INSERT INTO project_tasks (task_name, severity_level) VALUES ('Hardware Swap', 'Critical');
INSERT INTO project_members (job_function) VALUES ('Analyst');

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN skills TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_index INTEGER;
ALTER TABLE project_members ADD COLUMN comments TEXT;

UPDATE projects SET description = 'Main cloud infrastructure project' WHERE id = 1;
UPDATE departments SET head_of_dept = 'John Doe' WHERE department_name = 'Engineering';
UPDATE user_profiles SET skills = 'SQL, Python, Java' WHERE username = 'alice_dev';
UPDATE project_tasks SET difficulty_index = 5 WHERE severity_level = 'Critical';
UPDATE project_members SET comments = 'Assigned for Q1' WHERE job_function = 'Lead Developer';

ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_number INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (department_name, code, floor_number) VALUES ('Logistics', 'LOG', 1);
INSERT INTO user_profiles (username, contact_email, office_building) VALUES ('grace_log', 'grace@log.com', 'Building B');
INSERT INTO projects (project_title, client_name) VALUES ('Fleet Optimization', 'Logistics Ltd');
INSERT INTO project_tasks (task_name, ticket_number) VALUES ('Route Analysis', 101);
INSERT INTO project_members (job_function, performance_rating) VALUES ('Coordinator', 5);

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

UPDATE projects SET is_confidential = TRUE WHERE project_title = 'Audit 2024';
UPDATE departments SET is_public = FALSE WHERE department_name = 'Finance';
UPDATE user_profiles SET is_remote = TRUE WHERE username = 'alice_dev';
UPDATE project_tasks SET is_blocked = TRUE WHERE task_name = 'Database Sharding';
UPDATE project_members SET is_primary = FALSE WHERE job_function = 'Analyst';

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN language_pref VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_assignment_date DATE;

INSERT INTO departments (department_name, code, building_code) VALUES ('R&D', 'RD_01', 'BLD-X');
INSERT INTO user_profiles (username, contact_email, language_pref) VALUES ('henry_rd', 'henry@rd.com', 'EN');
INSERT INTO projects (project_title, category) VALUES ('Quantum Computing', 'Research');
INSERT INTO project_tasks (task_name, dependency_id) VALUES ('Theoretical Modeling', 1);
INSERT INTO project_members (job_function, start_assignment_date) VALUES ('Researcher', '2024-01-01');

ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_taken INTEGER;

UPDATE projects SET estimated_cost = 50000.00 WHERE project_title = 'Cloud Migration';
UPDATE departments SET contact_extension = 1234 WHERE department_name = 'Engineering';
UPDATE user_profiles SET emergency_contact = 'Jane Doe' WHERE username = 'alice_dev';
UPDATE project_tasks SET verification_status = 'Pending' WHERE task_name = 'Database Sharding';
UPDATE project_members SET vacation_days_taken = 0 WHERE job_function = 'Lead Developer';

ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(255);

INSERT INTO departments (department_name, code, department_lead_id) VALUES ('Legal', 'LGL', 4);
INSERT INTO user_profiles (username, contact_email, profile_picture_url) VALUES ('ivy_legal', 'ivy@legal.com', 'http://img.com/ivy.jpg');
INSERT INTO projects (project_title, launch_date) VALUES ('Compliance 2025', '2025-01-01');
INSERT INTO project_tasks (task_name, created_by_id) VALUES ('Contract Review', 1);
INSERT INTO project_members (job_function, department_group) VALUES ('Legal Counsel', 'Compliance');

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;

UPDATE user_profiles SET secondary_email = 'private@mail.com' WHERE username = 'alice_dev';
UPDATE projects SET vendor_contact = 'CloudCorp Inc' WHERE project_title = 'Cloud Migration';
UPDATE departments SET operating_hours = '0900-1700' WHERE department_name = 'Engineering';
UPDATE project_tasks SET sprint_id = 1 WHERE task_name = 'Refactor Auth Module';
UPDATE project_members SET is_mentor = TRUE WHERE job_function = 'Lead Developer';

ALTER TABLE user_profiles ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN project_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN weekly_hours_limit INTEGER;

UPDATE user_profiles SET access_level = 5 WHERE username = 'admin_user';
UPDATE projects SET milestone_count = 3 WHERE project_title = 'Cloud Migration';
UPDATE departments SET project_count = 10 WHERE department_name = 'Engineering';
UPDATE project_tasks SET story_points = 8 WHERE task_name = 'Refactor Auth Module';
UPDATE project_members SET weekly_hours_limit = 40 WHERE job_function = 'Lead Developer'