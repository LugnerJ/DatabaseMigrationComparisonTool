DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS project_lead;
DROP USER IF EXISTS dev_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    tags TEXT[],
    documentation_link VARCHAR(500)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER DEFAULT 0,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level VARCHAR(50),
    notes TEXT,
    last_updated TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_lead;
GRANT developer_role TO dev_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users (username, email, full_name, department, job_title) VALUES 
('admin_user', 'admin@corp.com', 'System Admin', 'IT', 'Administrator'),
('lead_manager', 'manager@corp.com', 'Alice Manager', 'Management', 'Project Lead'),
('dev_one', 'dev1@corp.com', 'Bob Developer', 'Engineering', 'Software Engineer'),
('dev_two', 'dev2@corp.com', 'Charlie Developer', 'Engineering', 'Junior Dev'),
('qa_tester', 'qa@corp.com', 'Diana Tester', 'QA', 'QA Analyst'),
('hr_staff', 'hr@corp.com', 'Eve HR', 'HR', 'HR Specialist'),
('support_agent', 'support@corp.com', 'Frank Support', 'Support', 'Tech Support'),
('ux_designer', 'ux@corp.com', 'Grace Designer', 'Design', 'UI/UX Designer'),
('sales_rep', 'sales@corp.com', 'Hank Sales', 'Sales', 'Sales Rep'),
('marketing_lead', 'marketing@corp.com', 'Ivy Marketing', 'Marketing', 'Marketing Manager');

INSERT INTO projects (project_name, description, budget, status, priority) VALUES 
('Infrastructure Upgrade', 'Upgrading the core server cluster', 50000.00, 'in_progress', 3),
('Mobile App Launch', 'New consumer application', 120000.00, 'planned', 2),
('Security Audit', 'Comprehensive audit of systems', 75000.00, 'planning', 1),
('Customer Portal Refactor', 'Modernizing the legacy web portal', 95000.00, 'in_progress', 2),
('AI Research Initiative', 'Exploring LLM integration', 200000.00, 'research', 3);

INSERT INTO project_tasks (project_id, task_title, status, complexity_score) VALUES 
(1, 'Deploy Database Cluster', 'in_progress', 8),
(1, 'Configure Load Balancer', 'todo', 5),
(2, 'Design User Flow', 'done', 3),
(2, 'Backend API Auth', 'in_progress', 7),
(3, 'Penetration Testing', 'todo', 9),
(3, 'Patch Management', 'todo', 4),
(4, 'Migration of Legacy Data', 'in_progress', 6),
(4, 'Frontend UI Component Build', 'todo', 4),
(5, 'Data Preparation', 'in_progress', 5),
(5, 'Training Model', 'todo', 10);

INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES 
(1, 2, 'Project Manager', TRUE),
(1, 3, 'Backend Developer', FALSE),
(2, 2, 'Project Manager', TRUE),
(2, 4, 'Mobile Dev', FALSE),
(3, 1, 'Security Lead', TRUE),
(4, 2, 'Project Manager', TRUE),
(4, 8, 'UI Designer', FALSE),
(5, 5, 'Data Engineer', FALSE),
(5, 2, 'Lead Researcher', TRUE),
(5, 3, 'Infrastructure Dev', FALSE);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;