DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    department_code VARCHAR(10),
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_index FLOAT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permission_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200),
    task_description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    completed_hours INTEGER,
    task_status VARCHAR(20),
    task_priority INTEGER,
    complexity_score FLOAT,
    dependency_task_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, department_code, security_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Alpha Project', 1, 50000.00, 'OPEN', 0.95);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (1, 1, 'Initial Setup', 1, 5.5);
INSERT INTO users (username, email, department_code, security_level) VALUES ('dev_lead', 'lead@corp.com', 'DEV', 8);
INSERT INTO users (username, email, department_code, security_level) VALUES ('junior_dev', 'junior@corp.com', 'DEV', 2);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Beta Platform', 2, 75000.00, 'PLANNING', 0.88);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (2, 2, 'Lead Developer', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (2, 3, 'Junior Developer', FALSE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (2, 2, 'Architecture Design', 1, 9.2);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (2, 3, 'Frontend Boilerplate', 2, 4.1);
INSERT INTO users (username, email, department_code, security_level) VALUES ('hr_manager', 'hr@corp.com', 'HR', 5);
INSERT INTO users (username, email, department_code, security_level) VALUES ('support_staff', 'support@corp.com', 'SUP', 3);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Internal Audit', 4, 10000.00, 'OPEN', 0.50);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (3, 4, 'Auditor', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (3, 5, 'Support Analyst', FALSE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (3, 5, 'Data Entry', 3, 1.2);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (3, 4, 'Report Generation', 1, 6.0);
INSERT INTO users (username, email, department_code, security_level) VALUES ('intern_1', 'intern1@corp.com', 'DEV', 1);
INSERT INTO users (username, email, department_code, security_level) VALUES ('intern_2', 'intern2@corp.com', 'DEV', 1);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Research Labs', 1, 200000.00, 'RESEARCH', 0.99);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (4, 6, 'Intern', FALSE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (4, 7, 'Intern', FALSE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (4, 6, 'Literature Review', 5, 2.5);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (4, 7, 'Data Collection', 4, 3.8);
INSERT INTO users (username, email, department_code, security_level) VALUES ('ops_manager', 'ops@corp.com', 'OPS', 7);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('System Migration', 8, 15000.00, 'IN_PROGRESS', 0.75);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (5, 8, 'Ops Lead', TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (5, 8, 'Server Backup', 1, 7.2);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (5, 8, 'Hardware Refresh', 2, 8.1);
INSERT INTO users (username, email, department_code, security_level) VALUES ('sales_lead', 'sales@corp.com', 'SALES', 6);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Q4 Sales Blitz', 9, 5000.00, 'PLANNING', 0.60);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (6, 9, 'Sales Head', TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (6, 9, 'Client Outreach', 1, 4.5);
INSERT INTO users (username, email, department_code, security_level) VALUES ('analyst_1', 'a1@corp.com', 'BI', 4);
INSERT INTO users (username, email, department_code, security_level) VALUES ('analyst_2', 'a2@corp.com', 'BI', 4);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Market Analysis', 10, 12000.00, 'OPEN', 0.70);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (7, 10, 'Senior Analyst', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (7, 11, 'Junior Analyst', FALSE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (7, 10, 'Competitor Benchmarking', 2, 5.8);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (7, 11, 'Visualization', 3, 3.2);
INSERT INTO users (username, email, department_code, security_level) VALUES ('qa_lead', 'qa@corp.com', 'QA', 6);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Stress Test', 12, 8000.00, 'OPEN', 0.82);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (8, 12, 'QA Lead', TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (8, 12, 'Test Script Writing', 1, 6.5);
INSERT INTO users (username, email, department_code, security_level) VALUES ('legal_advisor', 'legal@corp.com', 'LGL', 9);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Policy Audit', 13, 2000.00, 'PLANNING', 0.40);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (9, 13, 'Legal Counsel', TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (9, 13, 'Drafting Guidelines', 1, 8.8);
INSERT INTO users (username, email, department_code, security_level) VALUES ('marketing_head', 'mkt@corp.com', 'MKT', 5);
INSERT INTO projects (project_name, owner_id, budget, status, priority_index) VALUES ('Brand Refresh', 14, 50000.00, 'OPEN', 0.77);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (10, 14, 'Brand Manager', TRUE);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (10, 14, 'Logo Revamp', 2, 4.0);
INSERT INTO project_tasks (project_id, assigned_user_id, title, task_priority, complexity_score) VALUES (10, 14, 'Social Media Setup', 1, 3.5)