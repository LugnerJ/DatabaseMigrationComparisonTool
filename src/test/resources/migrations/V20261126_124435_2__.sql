DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    office_location VARCHAR(100),
    headcount_target INTEGER DEFAULT 0,
    cost_center_code VARCHAR(20)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) DEFAULT 'employee',
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    date_of_birth DATE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    summary TEXT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    archived_at TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    internal_reference_id VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20) DEFAULT 'todo',
    category VARCHAR(50),
    severity VARCHAR(10) DEFAULT 'low',
    notes TEXT,
    progress_percentage INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 200000.00);

INSERT INTO users (username, email, role, department_id) VALUES ('admin_user', 'admin@corp.com', 'admin', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('dev_one', 'dev1@corp.com', 'developer', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('dev_two', 'dev2@corp.com', 'developer', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('mkt_lead', 'mkt_lead@corp.com', 'manager', 2);
INSERT INTO users (username, email, role, department_id) VALUES ('hr_rep', 'hr@corp.com', 'hr_staff', 3);

INSERT INTO projects (project_name, owner_id, status, budget_allocated) VALUES ('Migration Alpha', 1, 'in-progress', 50000.00);
INSERT INTO projects (project_name, owner_id, status, budget_allocated) VALUES ('Global Launch', 4, 'planning', 150000.00);
INSERT INTO projects (project_name, owner_id, status, budget_allocated) VALUES ('Cloud Cleanup', 2, 'completed', 10000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity) VALUES (1, 2, 'Database Setup', 'in-progress', 'high');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity) VALUES (1, 3, 'API Documentation', 'todo', 'medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity) VALUES (2, 4, 'Market Analysis', 'todo', 'low');

ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN head_count_actual INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

INSERT INTO departments (name, code, budget, parent_department_id) VALUES ('Software Infra', 'INF', 150000.00, 1);
INSERT INTO departments (name, code, budget, parent_department_id) VALUES ('Backend Services', 'BKS', 200000.00, 1);
INSERT INTO departments (name, code, budget, parent_department_id) VALUES ('Frontend Services', 'FTS', 200000.00, 1);
INSERT INTO departments (name, code, budget, parent_department_id) VALUES ('User Acquisition', 'UAC', 80000.00, 2);
INSERT INTO departments (name, code, budget, parent_department_id) VALUES ('Social Media', 'SOC', 70000.00, 2);

INSERT INTO users (username, email, job_title, department_id) VALUES ('infra_eng', 'infra@corp.com', 'Senior Engineer', 6);
INSERT INTO users (username, email, job_title, department_id) VALUES ('back_eng', 'back@corp.com', 'Lead Developer', 7);
INSERT INTO users (username, email, job_title, department_id) VALUES ('front_eng', 'front@corp.com', 'UX Designer', 8);
INSERT INTO users (username, email, job_title, department_id) VALUES ('ads_mgr', 'ads@corp.com', 'Ads Specialist', 9);
INSERT INTO users (username, email, job_title, department_id) VALUES ('social_media', 'soc@corp.com', 'Social Analyst', 10);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity, estimated_hours) VALUES (1, 6, 'Cluster Provisioning', 'in-progress', 'high', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity, estimated_hours) VALUES (1, 7, 'Database Schema Refactor', 'in-progress', 'high', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity, estimated_hours) VALUES (1, 8, 'Dashboard Theme Updates', 'todo', 'medium', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity, estimated_hours) VALUES (2, 9, 'Target Persona Analysis', 'todo', 'low', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, severity, estimated_hours) VALUES (2, 10, 'Campaign Ad Copy', 'todo', 'low', 10);

UPDATE projects SET color_code = '#FF5733' WHERE id = 1;
UPDATE projects SET color_code = '#33FF57' WHERE id = 2;
UPDATE projects SET color_code = '#3357FF' WHERE id = 3;
UPDATE users SET is_verified = TRUE WHERE role = 'admin';
UPDATE departments SET region = 'North America' WHERE id IN (1,2,3,4,5);
UPDATE departments SET region = 'Europe' WHERE id IN (6,7,8,9,10);
UPDATE project_tasks SET actual_hours = 10 WHERE status = 'in-progress';
UPDATE project_tasks SET notes = 'Prioritize the primary database node' WHERE severity = 'high';
UPDATE project_tasks SET notes = 'Check CSS library compatibility' WHERE task_name LIKE '%Dashboard%';
UPDATE projects SET summary = 'Migration of all legacy production systems' WHERE id = 1;
UPDATE projects SET summary = 'Global launch of new product line' WHERE id = 2;
UPDATE projects SET summary = 'Cleaning up old S3 buckets' WHERE id = 3;
UPDATE users SET job_title = 'Chief Executive' WHERE id = 1;
UPDATE users SET job_title = 'Lead Architect' WHERE id = 2;
UPDATE users SET job_title = 'Security Engineer' WHERE id = 3;
UPDATE users SET job_title = 'Marketing Lead' WHERE id = 4;
UPDATE users SET job_title = 'HR Assistant' WHERE id = 5;
UPDATE departments SET operating_hours = '09:00-17:00' WHERE name LIKE '%Engineering%';
UPDATE departments SET operating_hours = '10:00-18:00' WHERE name LIKE '%Marketing%';
UPDATE departments SET security_level = 5 WHERE name = 'Engineering';
UPDATE departments SET security_level = 3 WHERE name = 'Marketing';
UPDATE departments SET security_level = 2 WHERE name = 'Human Resources';