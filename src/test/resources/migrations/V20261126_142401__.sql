DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_id INTEGER
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_code CHAR(5)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level SMALLINT,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO project_manager;
INSERT INTO departments (dept_name, budget_allocation, location_code) VALUES ('Engineering', 500000.00, 'ENG01');
INSERT INTO departments (dept_name, budget_allocation, location_code) VALUES ('Marketing', 250000.00, 'MKT01');
INSERT INTO users (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie_analyst', 'charlie@company.com', 2);
INSERT INTO projects (project_name, start_date, status_code, manager_id) VALUES ('Cloud Migration', '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, start_date, status_code, manager_id) VALUES ('Brand Refresh', '2023-06-01', 'PLANNED', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (1, 'Database Schema Design', 1, 40, 2);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (1, 'API Integration', 2, 80, 2);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (2, 'Design Logo Concepts', 3, 20, 2);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (2, 'Social Media Campaign', 2, 50, 2);
ALTER TABLE users ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
UPDATE users SET last_login_time = CURRENT_TIMESTAMP WHERE username = 'alice_mgr';
UPDATE projects SET priority_rank = 1 WHERE project_name = 'Cloud Migration';
UPDATE projects SET priority_rank = 2 WHERE project_name = 'Brand Refresh';
UPDATE departments SET contact_email = 'eng-leads@company.com' WHERE dept_name = 'Engineering';
UPDATE departments SET contact_email = 'mkt-leads@company.com' WHERE dept_name = 'Marketing';
INSERT INTO users (username, email, department_id) VALUES ('dave_qa', 'dave@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('eve_hr', 'eve@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('frank_ops', 'frank@company.com', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'QA Engineer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'HR Liaison');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 6, 'DevOps');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (1, 'Performance Testing', 1, 30, 4);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (2, 'Internal Policy Review', 3, 10, 5);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (1, 'Infrastructure Provisioning', 1, 20, 6);
UPDATE users SET is_active = FALSE WHERE username = 'bob_dev';
DELETE FROM project_tasks WHERE estimated_hours < 5;
INSERT INTO users (username, email, department_id) VALUES ('grace_support', 'grace@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('heidi_sales', 'heidi@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('ivan_legal', 'ivan@company.com', 1);
INSERT INTO projects (project_name, start_date, status_code, manager_id) VALUES ('Legal Audit', '2023-10-01', 'PENDING', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 9, 'Compliance Officer');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (3, 'Review Terms', 1, 100, 9);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (3, 'Update Privacy Policy', 2, 60, 9);
UPDATE departments SET budget_allocation = 550000.00 WHERE dept_name = 'Engineering';
UPDATE departments SET budget_allocation = 275000.00 WHERE dept_name = 'Marketing';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_mgr';
UPDATE users SET phone_number = '555-0102' WHERE username = 'charlie_analyst';
UPDATE project_tasks SET due_date = '2023-12-31' WHERE project_id = 1;
UPDATE projects SET client_reference_id = 'REF-001' WHERE project_name = 'Cloud Migration';
UPDATE projects SET client_reference_id = 'REF-002' WHERE project_name = 'Brand Refresh';
INSERT INTO users (username, email, department_id) VALUES ('judy_intern', 'judy@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('kevin_dev', 'kevin@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('lisa_mgr', 'lisa@company.com', 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 10, 'Intern');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 11, 'Developer');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (2, 'File Organization', 4, 10, 10);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (1, 'Backend Bug Fixes', 2, 15, 11);
UPDATE users SET is_active = TRUE WHERE username = 'bob_dev';
UPDATE departments SET dept_name = 'Cloud Engineering' WHERE dept_name = 'Engineering';
UPDATE users SET department_id = 1 WHERE username = 'ivan_legal';
UPDATE projects SET status_code = 'COMPLETED' WHERE project_name = 'Cloud Migration' AND start_date < '2023-05-01';
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 3 WHERE dept_name = 'Cloud Engineering';
UPDATE departments SET floor_number = 2 WHERE dept_name = 'Marketing';
UPDATE users SET office_building = 'Main HQ' WHERE department_id = 1;
UPDATE users SET office_building = 'Annex B' WHERE department_id = 2;
INSERT INTO users (username, email, department_id) VALUES ('mallory_admin', 'mallory@company.com', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 13, 'System Administrator');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (3, 'User Access Log Review', 1, 5, 13);
UPDATE project_tasks SET priority_level = 1 WHERE task_description LIKE '%Bug%';
UPDATE users SET access_level = 2 WHERE username = 'mallory_admin';
INSERT INTO users (username, email, department_id) VALUES ('nathan_dev', 'nathan@company.com', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 14, 'Developer');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (1, 'Documentation', 3, 25, 14);
UPDATE projects SET status_code = 'ON_HOLD' WHERE project_name = 'Brand Refresh';
UPDATE project_tasks SET due_date = '2024-01-15' WHERE due_date IS NULL;
UPDATE users SET email = 'nathan.new@company.com' WHERE username = 'nathan_dev';
UPDATE departments SET budget_allocation = 600000.00 WHERE dept_name = 'Cloud Engineering';
INSERT INTO users (username, email, department_id) VALUES ('olivia_analyst', 'olivia@company.com', 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 15, 'Marketing Analyst');
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours, assigned_to) VALUES (2, 'Market Research', 2, 30, 15);
UPDATE users SET is_active = TRUE WHERE username = 'judy_intern';
UPDATE projects SET priority_rank = 3 WHERE project_name = 'Legal Audit';
UPDATE users SET office_building = 'Annex C' WHERE username = 'heidi_sales';
UPDATE projects SET status_code = 'ARCHIVED' WHERE status_code = 'COMPLETED';
UPDATE departments SET contact_email = 'cloud-leads@company.com' WHERE dept_name = 'Cloud Engineering';
UPDATE users SET access_level = 3 WHERE username = 'alice_mgr';
UPDATE users SET access_level = 2 WHERE username = 'lisa_mgr';
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 1, 'Project Manager');
UPDATE project_tasks SET priority_level = 4 WHERE estimated_hours < 10;
UPDATE users SET phone_number = '555-9999' WHERE username = 'mallory_admin';
UPDATE projects SET client_reference_id = 'NULL-REF' WHERE client_reference_id IS NULL;
UPDATE users SET email = 'alice.management@company.com' WHERE username = 'alice_mgr';
UPDATE departments SET dept_name = 'Marketing Operations' WHERE dept_name = 'Marketing';
UPDATE projects SET priority_rank = 10 WHERE project_name = 'Brand Refresh';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'frank_ops';
UPDATE users SET is_active = FALSE WHERE username = 'dave_qa';
UPDATE project_tasks SET estimated_hours = 100 WHERE task_description = 'API Integration';
UPDATE users SET department_id = 2 WHERE username = 'grace_support';
UPDATE projects SET end_date = '2024-12-31' WHERE project_name = 'Legal Audit';
UPDATE departments SET budget_allocation = 300000.00 WHERE dept_name = 'Marketing Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Annex D' WHERE username = 'grace_support';
UPDATE project_tasks SET task_description = 'Advanced Database Design' WHERE task_description = 'Database Schema Design';
UPDATE users SET phone_number = '555-1111' WHERE username = 'kevin_dev';
UPDATE projects SET status_code = 'ACTIVE' WHERE project_name = 'Brand Refresh';
UPDATE users SET is_active = TRUE WHERE username = 'dave_qa';
UPDATE projects SET priority_rank = 5 WHERE project_name = 'Cloud Migration';
UPDATE users SET email = 'lisa.manager@company.com' WHERE username = 'lisa_mgr';
UPDATE departments SET floor_number = 1 WHERE dept_name = 'Marketing Operations';
UPDATE project_tasks SET priority_level = 2 WHERE task_description = 'Social Media Campaign';
UPDATE users SET access_level = 1 WHERE username = 'nathan_dev';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'ivan_legal';
UPDATE projects SET client_reference_id = 'REF-003' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-2222' WHERE username = 'ivan_legal';
UPDATE project_tasks SET due_date = '2024-06-01' WHERE task_description = 'Market Research';
UPDATE users SET is_active = FALSE WHERE username = 'judy_intern';
UPDATE departments SET dept_name = 'Operations' WHERE dept_name = 'Marketing Operations';
UPDATE users SET office_building = 'Annex A' WHERE username = 'olivia_analyst';
UPDATE project_tasks SET estimated_hours = 120 WHERE task_description = 'Review Terms';
UPDATE projects SET status_code = 'CLOSED' WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 2 WHERE username = 'frank_ops';
UPDATE users SET phone_number = '555-3333' WHERE username = 'olivia_analyst';
UPDATE project_tasks SET priority_level = 1 WHERE task_description = 'Infrastructure Provisioning';
UPDATE projects SET end_date = '2023-12-31' WHERE project_name = 'Brand Refresh';
UPDATE users SET email = 'frank.ops@company.com' WHERE username = 'frank_ops';
UPDATE departments SET floor_number = 4 WHERE dept_name = 'Operations';
UPDATE users SET is_active = TRUE WHERE username = 'judy_intern';
UPDATE project_tasks SET task_description = 'UI Design' WHERE task_description = 'Design Logo Concepts';
UPDATE users SET office_building = 'Annex B' WHERE username = 'kevin_dev';
UPDATE projects SET priority_rank = 1 WHERE project_name = 'Legal Audit';
UPDATE users SET access_level = 1 WHERE username = 'grace_support';
UPDATE projects SET status_code = 'ACTIVE' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-4444' WHERE username = 'grace_support';
UPDATE project_tasks SET due_date = '2024-03-01' WHERE task_description = 'UI Design';
UPDATE users SET email = 'judy.intern@company.com' WHERE username = 'judy_intern';
UPDATE departments SET budget_allocation = 350000.00 WHERE dept_name = 'Operations';
UPDATE users SET is_active = FALSE WHERE username = 'mallory_admin';
UPDATE project_tasks SET estimated_hours = 15 WHERE task_description = 'Documentation';
UPDATE projects SET client_reference_id = 'REF-999' WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 3 WHERE username = 'mallory_admin';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'nathan_dev';
UPDATE projects SET status_code = 'FINISHED' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-5555' WHERE username = 'nathan_dev';
UPDATE project_tasks SET priority_level = 3 WHERE task_description = 'Backend Bug Fixes';
UPDATE users SET is_active = TRUE WHERE username = 'mallory_admin';
UPDATE departments SET dept_name = 'Corporate Operations' WHERE dept_name = 'Operations';
UPDATE users SET email = 'mallory.admin@company.com' WHERE username = 'mallory_admin';
UPDATE projects SET priority_rank = 2 WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 1 WHERE username = 'kevin_dev';
UPDATE users SET office_building = 'Annex C' WHERE username = 'olivia_analyst';
UPDATE projects SET end_date = '2024-05-01' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-6666' WHERE username = 'olivia_analyst';
UPDATE project_tasks SET due_date = '2024-02-01' WHERE task_description = 'Backend Bug Fixes';
UPDATE users SET is_active = FALSE WHERE username = 'grace_support';
UPDATE departments SET floor_number = 5 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 2 WHERE username = 'nathan_dev';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'mallory_admin';
UPDATE projects SET client_reference_id = 'REF-777' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-7777' WHERE username = 'mallory_admin';
UPDATE project_tasks SET estimated_hours = 45 WHERE task_description = 'Performance Testing';
UPDATE users SET is_active = TRUE WHERE username = 'grace_support';
UPDATE users SET email = 'grace.support@company.com' WHERE username = 'grace_support';
UPDATE projects SET priority_rank = 4 WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 1 WHERE username = 'olivia_analyst';
UPDATE users SET office_building = 'Annex A' WHERE username = 'charlie_analyst';
UPDATE projects SET status_code = 'ARCHIVED' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-8888' WHERE username = 'charlie_analyst';
UPDATE project_tasks SET due_date = '2024-04-01' WHERE task_description = 'Performance Testing';
UPDATE users SET is_active = FALSE WHERE username = 'ivan_legal';
UPDATE departments SET budget_allocation = 400000.00 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'bob_dev';
UPDATE projects SET client_reference_id = 'REF-666' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-0000' WHERE username = 'bob_dev';
UPDATE project_tasks SET estimated_hours = 25 WHERE task_description = 'Update Privacy Policy';
UPDATE users SET is_active = TRUE WHERE username = 'ivan_legal';
UPDATE users SET email = 'ivan.legal@company.com' WHERE username = 'ivan_legal';
UPDATE projects SET priority_rank = 6 WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 2 WHERE username = 'charlie_analyst';
UPDATE users SET office_building = 'Annex B' WHERE username = 'lisa_mgr';
UPDATE projects SET status_code = 'COMPLETED' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-1234' WHERE username = 'lisa_mgr';
UPDATE project_tasks SET due_date = '2024-05-01' WHERE task_description = 'Update Privacy Policy';
UPDATE users SET is_active = FALSE WHERE username = 'kevin_dev';
UPDATE departments SET floor_number = 2 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 3 WHERE username = 'alice_mgr';
UPDATE users SET office_building = 'Annex D' WHERE username = 'dave_qa';
UPDATE projects SET client_reference_id = 'REF-555' WHERE project_name = 'Cloud Migration';
UPDATE users SET phone_number = '555-4321' WHERE username = 'dave_qa';
UPDATE project_tasks SET estimated_hours = 50 WHERE task_description = 'Social Media Campaign';
UPDATE users SET is_active = TRUE WHERE username = 'kevin_dev';
UPDATE users SET email = 'kevin.dev@company.com' WHERE username = 'kevin_dev';
UPDATE projects SET priority_rank = 3 WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 1 WHERE username = 'heidi_sales';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'frank_ops';
UPDATE projects SET status_code = 'CLOSED' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-9876' WHERE username = 'frank_ops';
UPDATE project_tasks SET due_date = '2024-06-01' WHERE task_description = 'Social Media Campaign';
UPDATE users SET is_active = FALSE WHERE username = 'charlie_analyst';
UPDATE departments SET budget_allocation = 450000.00 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Annex C' WHERE username = 'alice_mgr';
UPDATE projects SET client_reference_id = 'REF-444' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-6789' WHERE username = 'alice_mgr';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_description = 'File Organization';
UPDATE users SET is_active = TRUE WHERE username = 'charlie_analyst';
UPDATE users SET email = 'charlie.analyst@company.com' WHERE username = 'charlie_analyst';
UPDATE projects SET priority_rank = 2 WHERE project_name = 'Legal Audit';
UPDATE users SET access_level = 2 WHERE username = 'mallory_admin';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'nathan_dev';
UPDATE projects SET status_code = 'DONE' WHERE project_name = 'Cloud Migration';
UPDATE users SET phone_number = '555-5432' WHERE username = 'nathan_dev';
UPDATE project_tasks SET due_date = '2024-07-01' WHERE task_description = 'File Organization';
UPDATE users SET is_active = FALSE WHERE username = 'olivia_analyst';
UPDATE departments SET floor_number = 3 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Annex A' WHERE username = 'grace_support';
UPDATE projects SET client_reference_id = 'REF-333' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-2121' WHERE username = 'grace_support';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_description = 'User Access Log Review';
UPDATE users SET is_active = TRUE WHERE username = 'olivia_analyst';
UPDATE users SET email = 'olivia.analyst@company.com' WHERE username = 'olivia_analyst';
UPDATE projects SET priority_rank = 1 WHERE project_name = 'Cloud Migration';
UPDATE users SET access_level = 2 WHERE username = 'nathan_dev';
UPDATE users SET office_building = 'Annex B' WHERE username = 'ivan_legal';
UPDATE projects SET status_code = 'DONE' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-3131' WHERE username = 'ivan_legal';
UPDATE project_tasks SET due_date = '2024-08-01' WHERE task_description = 'User Access Log Review';
UPDATE users SET is_active = FALSE WHERE username = 'heidi_sales';
UPDATE departments SET budget_allocation = 500000.00 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'mallory_admin';
UPDATE projects SET client_reference_id = 'REF-222' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-4141' WHERE username = 'mallory_admin';
UPDATE project_tasks SET estimated_hours = 60 WHERE task_description = 'Market Research';
UPDATE users SET is_active = TRUE WHERE username = 'heidi_sales';
UPDATE users SET email = 'heidi.sales@company.com' WHERE username = 'heidi_sales';
UPDATE projects SET priority_rank = 4 WHERE project_name = 'Legal Audit';
UPDATE users SET access_level = 3 WHERE username = 'lisa_mgr';
UPDATE users SET office_building = 'Annex C' WHERE username = 'kevin_dev';
UPDATE projects SET status_code = 'DONE' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-5151' WHERE username = 'kevin_dev';
UPDATE project_tasks SET due_date = '2024-09-01' WHERE task_description = 'Market Research';
UPDATE users SET is_active = FALSE WHERE username = 'bob_dev';
UPDATE departments SET floor_number = 4 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Annex D' WHERE username = 'dave_qa';
UPDATE projects SET client_reference_id = 'REF-111' WHERE project_name = 'Cloud Migration';
UPDATE users SET phone_number = '555-6161' WHERE username = 'dave_qa';
UPDATE project_tasks SET estimated_hours = 10 WHERE task_description = 'Backend Bug Fixes';
UPDATE users SET is_active = TRUE WHERE username = 'bob_dev';
UPDATE users SET email = 'bob.dev@company.com' WHERE username = 'bob_dev';
UPDATE projects SET priority_rank = 2 WHERE project_name = 'Brand Refresh';
UPDATE users SET access_level = 2 WHERE username = 'alice_mgr';
UPDATE users SET office_building = 'Main HQ' WHERE username = 'frank_ops';
UPDATE projects SET status_code = 'DONE' WHERE project_name = 'Cloud Migration';
UPDATE users SET phone_number = '555-7171' WHERE username = 'frank_ops';
UPDATE project_tasks SET due_date = '2024-10-01' WHERE task_description = 'Backend Bug Fixes';
UPDATE users SET is_active = FALSE WHERE username = 'judy_intern';
UPDATE departments SET budget_allocation = 550000.00 WHERE dept_name = 'Corporate Operations';
UPDATE users SET access_level = 1 WHERE username = 'judy_intern';
UPDATE users SET office_building = 'Annex A' WHERE username = 'grace_support';
UPDATE projects SET client_reference_id = 'REF-000' WHERE project_name = 'Brand Refresh';
UPDATE users SET phone_number = '555-8181' WHERE username = 'grace_support';
UPDATE project_tasks SET estimated_hours = 30 WHERE task_description = 'UI Design';
UPDATE users SET is_active = TRUE WHERE username = 'judy_intern';
UPDATE users SET email = 'judy.intern@company.com' WHERE username = 'judy_intern';
UPDATE projects SET priority_rank = 5 WHERE project_name = 'Legal Audit';
UPDATE users SET access_level = 3 WHERE username = 'alice_mgr';
UPDATE users SET office_building = 'Annex B' WHERE username = 'ivan_legal';
UPDATE projects SET status_code = 'DONE' WHERE project_name = 'Legal Audit';
UPDATE users SET phone_number = '555-9191' WHERE username = 'ivan_legal';
UPDATE project_tasks SET due_date = '2024-11-01' WHERE task_description = 'UI Design';