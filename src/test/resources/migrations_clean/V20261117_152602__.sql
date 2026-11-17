DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    hired_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path VARCHAR(1024),
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id, role, salary) VALUES ('admin_user', 'admin@corp.com', 1, 'admin', 95000);
INSERT INTO users (username, email, department_id, role, salary) VALUES ('dev_one', 'dev1@corp.com', 1, 'developer', 75000);
INSERT INTO projects (title, description, budget, manager_id) VALUES ('Migration Alpha', 'Core DB Migration', 50000.00, 1);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Creation', 2, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'User Setup', 1, 20);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting the implementation.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Ensure all constraints are met.');
INSERT INTO task_attachments (task_id, file_path, file_type) VALUES (1, '/docs/schema.sql', 'sql');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
INSERT INTO departments (name, code, budget_center) VALUES ('Operations', 'OPS', 'BC-999');
UPDATE users SET salary = salary * 1.05 WHERE role = 'developer';
DELETE FROM task_comments WHERE id IN (SELECT id FROM task_comments WHERE comment_text IS NULL);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(1000);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
INSERT INTO users (username, email, department_id, role, salary) VALUES ('temp_user', 'temp@corp.com', 2, 'guest', 40000);
UPDATE tasks SET is_completed = TRUE WHERE deadline < CURRENT_DATE;
ALTER TABLE users RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE tasks RENAME COLUMN description TO details;
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('fin_analyst', 'fin@corp.com', 4, 'analyst', 80000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Audit Q4', 'Financial audit', 20000.00, 3);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_archived = TRUE WHERE id = 1;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER REFERENCES users(id);
UPDATE tasks SET created_by_user_id = 1;
ALTER TABLE task_attachments ADD COLUMN file_size_kb INTEGER;
UPDATE task_attachments SET file_size_kb = 1024;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE projects ALTER COLUMN description SET NOT NULL;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
INSERT INTO departments (name, code, office_location) VALUES ('Research', 'RES', 'Building B');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('res_lead', 'res@corp.com', 5, 'lead', 120000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Innovation Lab', 'R&D Project', 150000.00, 4);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, created_by_user_id) VALUES (3, 'Setup Lab', 4, 100, 4);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 4, 'Project Lead');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE users SET phone_number = '555-0102' WHERE id = 2;
UPDATE users SET phone_number = '555-0103' WHERE id = 3;
UPDATE users SET phone_number = '555-0104' WHERE id = 4;
INSERT INTO departments (name, code) VALUES ('Security', 'SEC');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('sec_officer', 'sec@corp.com', 6, 'officer', 90000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Security Audit', 'System Hardening', 30000.00, 5);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
UPDATE task_comments SET is_deleted = FALSE;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO departments (name, code) VALUES ('Logistics', 'LOG');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('log_mgr', 'log@corp.com', 7, 'manager', 70000);
ALTER TABLE users ALTER COLUMN base_salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN allocated_budget SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
UPDATE tasks SET priority_label = 'HIGH' WHERE estimated_hours > 50;
UPDATE tasks SET priority_label = 'LOW' WHERE estimated_hours <= 50;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('legal_counsel', 'legal@corp.com', 8, 'counsel', 130000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Compliance Review', 'Legal Audit', 45000.00, 6);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, created_by_user_id) VALUES (4, 'Verify Contracts', 6, 60, 6);
ALTER TABLE task_attachments ADD COLUMN uploader_id INTEGER REFERENCES users(id);
UPDATE task_attachments SET uploader_id = 1;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE project_assignments SET end_date = CURRENT_DATE + INTERVAL '1 year';
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE users ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('sup_lead', 'sup@corp.com', 9, 'lead', 65000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Customer Support Portal', 'Portal Redesign', 25000.00, 7);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, created_by_user_id) VALUES (5, 'Bug Fixes', 7, 30, 7);
ALTER TABLE tasks RENAME COLUMN severity_level TO priority_code;
ALTER TABLE users RENAME COLUMN bio TO professional_summary;
ALTER TABLE projects RENAME COLUMN version_number TO project_iteration;
INSERT INTO departments (name, code) VALUES ('Training', 'TRN');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('trn_coord', 'trn@corp.com', 10, 'coordinator', 55000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Onboarding Program', 'Training Series', 10000.00, 8);
ALTER TABLE users ALTER COLUMN professional_summary TYPE TEXT;
ALTER TABLE projects ALTER COLUMN description TYPE TEXT;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE users ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
UPDATE users SET preferred_language = 'en';
UPDATE users SET remote_worker = TRUE WHERE department_id = 1;
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, email, department_id, role, base_salary) VALUES ('sales_rep', 'sales@corp.com', 11, 'representative', 85000);
INSERT INTO projects (title, description, allocated_budget, manager_id) VALUES ('Annual Sales Push', 'Regional Targets', 200000.00, 9);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, created_by_user_id) VALUES (6, 'Lead Generation', 9, 80, 9);
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_attachments ALTER COLUMN uploaded_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_DATE;
ALTER TABLE users ALTER COLUMN hired_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
UPDATE projects SET project_lead_email = 'manager@corp.com';
ALTER TABLE departments RENAME COLUMN code TO department_code;
ALTER TABLE users RENAME COLUMN role TO job_role;
ALTER TABLE tasks RENAME COLUMN deadline TO due_date;
ALTER TABLE projects RENAME COLUMN title TO project_name;