DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_user;
INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Support', 'Building E', 150000.00);
INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('alice_eng', 'alice@company.com', 1, 3);
INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('bob_mkt', 'bob@company.com', 2, 2);
INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('charlie_hr', 'charlie@company.com', 3, 2);
INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('dave_fin', 'dave@company.com', 4, 3);
INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('eve_sup', 'eve@company.com', 5, 1);
INSERT INTO projects (project_code, project_name, start_date, end_date, manager_id, status) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 'In Progress');
INSERT INTO projects (project_code, project_name, start_date, end_date, manager_id, status) VALUES ('PRJ-002', 'Q1 Branding', '2023-02-01', '2023-05-01', 2, 'Completed');
INSERT INTO projects (project_code, project_name, start_date, end_date, manager_id, status) VALUES ('PRJ-003', 'Staff Portal', '2023-03-01', '2023-12-01', 3, 'In Progress');
INSERT INTO projects (project_code, project_name, start_date, end_date, manager_id, status) VALUES ('PRJ-004', 'Audit Tool', '2023-04-01', '2024-04-01', 4, 'Planned');
INSERT INTO projects (project_code, project_name, start_date, end_date, manager_id, status) VALUES ('PRJ-005', 'Ticketing Update', '2023-05-01', '2023-06-01', 5, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Refactor Auth', 'Fix logic', 1, 1, '2023-10-01 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Update DB', 'Migrate tables', 2, 1, '2023-10-15 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Design Logo', 'Rebranding', 1, 2, '2023-04-01 09:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (3, 'Profile page', 'Frontend work', 2, 3, '2023-11-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (4, 'Report export', 'Generate CSV', 3, 4, '2024-01-01 10:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (5, 'Fix Bug X', 'Issue reported', 1, 5, '2023-05-20 14:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Optimize Query', 'Database tuning', 2, 1, '2023-11-10 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Social media', 'Posting', 3, 2, '2023-04-20 09:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (3, 'Policy review', 'Compliance', 1, 3, '2023-09-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (4, 'Setup logs', 'Security auditing', 2, 4, '2024-02-01 10:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (5, 'Ticket archiving', 'Cleanup', 3, 5, '2023-05-25 14:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Unit tests', 'Coverage', 1, 1, '2023-12-01 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Email campaign', 'Newsletters', 2, 2, '2023-04-30 09:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (3, 'Payroll system', 'Pay cycles', 1, 3, '2023-10-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (4, 'Security review', 'Pen testing', 1, 4, '2024-03-01 10:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (5, 'FAQ Update', 'New documents', 2, 5, '2023-06-01 14:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'API Docs', 'Swagger', 3, 1, '2023-12-15 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Blog post', 'Tech article', 3, 2, '2023-05-01 09:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (3, 'Onboarding', 'New hires', 2, 3, '2023-11-15 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (4, 'Data backup', 'Sync', 2, 4, '2024-03-15 10:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (5, 'Escalation log', 'Review', 1, 5, '2023-06-10 14:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'CI/CD Pipeline', 'Jenkins', 1, 1, '2024-01-01 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Feedback analysis', 'Customer data', 2, 2, '2023-05-05 09:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (3, 'Benefits handbook', 'Updates', 3, 3, '2023-12-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (4, 'Tax audit prep', 'Internal report', 1, 4, '2024-04-01 10:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (5, 'Hardware request', 'Inventory', 3, 5, '2023-06-15 14:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'VPC Setup', 'Networking', 2, 1, '2023-12-20 12:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Landing page', 'Conversion', 1, 2, '2023-05-10 09:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (3, 'Performance review', 'Annual cycle', 1, 3, '2023-12-15 17:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (4, 'Ledger reconcile', 'Quarterly close', 2, 4, '2024-04-15 10:00:00');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (5, 'Knowledge base', 'Documentation', 2, 5, '2023-06-20 14:00:00');
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 5 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 8 WHERE task_id = 5;
UPDATE project_tasks SET estimated_hours = 12 WHERE task_id = 6;
UPDATE project_tasks SET estimated_hours = 7 WHERE task_id = 7;
UPDATE project_tasks SET estimated_hours = 3 WHERE task_id = 8;
UPDATE project_tasks SET estimated_hours = 11 WHERE task_id = 9;
UPDATE project_tasks SET estimated_hours = 14 WHERE task_id = 10;
UPDATE project_tasks SET estimated_hours = 6 WHERE task_id = 11;
UPDATE project_tasks SET estimated_hours = 9 WHERE task_id = 12;
UPDATE project_tasks SET estimated_hours = 4 WHERE task_id = 13;
UPDATE project_tasks SET estimated_hours = 13 WHERE task_id = 14;
UPDATE project_tasks SET estimated_hours = 2 WHERE task_id = 15;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 16;
UPDATE project_tasks SET estimated_hours = 5 WHERE task_id = 17;
UPDATE project_tasks SET estimated_hours = 7 WHERE task_id = 18;
UPDATE project_tasks SET estimated_hours = 8 WHERE task_id = 19;
UPDATE project_tasks SET estimated_hours = 12 WHERE task_id = 20;
UPDATE project_tasks SET estimated_hours = 6 WHERE task_id = 21;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 22;
UPDATE project_tasks SET estimated_hours = 4 WHERE task_id = 23;
UPDATE project_tasks SET estimated_hours = 9 WHERE task_id = 24;
UPDATE project_tasks SET estimated_hours = 3 WHERE task_id = 25;
UPDATE project_tasks SET estimated_hours = 11 WHERE task_id = 26;
UPDATE project_tasks SET estimated_hours = 8 WHERE task_id = 27;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 28;
UPDATE project_tasks SET estimated_hours = 14 WHERE task_id = 29;
UPDATE project_tasks SET estimated_hours = 7 WHERE task_id = 30;
UPDATE projects SET project_tags = 'infrastructure, critical' WHERE project_id = 1;
UPDATE projects SET project_tags = 'branding, external' WHERE project_id = 2;
UPDATE projects SET project_tags = 'internal, hr' WHERE project_id = 3;
UPDATE projects SET project_tags = 'finance, security' WHERE project_id = 4;
UPDATE projects SET project_tags = 'support, internal' WHERE project_id = 5;