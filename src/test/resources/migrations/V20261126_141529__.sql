DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50)
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    manager_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO organizations (name, industry, tax_identifier) VALUES ('Global Tech Solutions', 'Software', 'TAX-998877');
INSERT INTO users_profiles (org_id, username, email, full_name) VALUES (1, 'admin_user', 'admin@globaltech.com', 'System Admin');
INSERT INTO projects (org_id, manager_id, title, budget, priority_level) VALUES (1, 1, 'Migration Project A', 50000.00, 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_status) VALUES (1, 1, 'Schema Design', 'IN_PROGRESS');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 1, 'Lead Developer');
INSERT INTO organizations (name, industry, tax_identifier) VALUES ('Logistics Pro', 'Transportation', 'TAX-112233');
INSERT INTO users_profiles (org_id, username, email, full_name) VALUES (2, 'logistics_lead', 'lead@logistics.com', 'John Logistics');
INSERT INTO projects (org_id, manager_id, title, budget, priority_level) VALUES (2, 2, 'Routing Optimization', 75000.00, 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_status) VALUES (2, 2, 'Algorithm Review', 'PENDING');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for stakeholder approval.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 2, 'Project Manager');
INSERT INTO organizations (name, industry, tax_identifier) VALUES ('Retail King', 'Commerce', 'TAX-445566');
INSERT INTO users_profiles (org_id, username, email, full_name) VALUES (3, 'retail_owner', 'boss@retail.com', 'Retail Boss');
INSERT INTO projects (org_id, manager_id, title, budget, priority_level) VALUES (3, 3, 'Store Expansion', 120000.00, 3);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_status) VALUES (3, 3, 'Site Selection', 'OPEN');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Looking at locations in downtown.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (3, 3, 'Executive Sponsor');
INSERT INTO organizations (name, industry, tax_identifier) VALUES ('Green Energy Corp', 'Energy', 'TAX-778899');
INSERT INTO users_profiles (org_id, username, email, full_name) VALUES (4, 'green_eng', 'engineer@green.com', 'Solar Specialist');
INSERT INTO projects (org_id, manager_id, title, budget, priority_level) VALUES (4, 4, 'Solar Panel Installation', 200000.00, 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_status) VALUES (4, 4, 'Panel Wiring', 'IN_PROGRESS');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Roof inspection passed.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (4, 4, 'Lead Engineer');
INSERT INTO organizations (name, industry, tax_identifier) VALUES ('Finance Group', 'Fintech', 'TAX-001122');
INSERT INTO users_profiles (org_id, username, email, full_name) VALUES (5, 'fin_analyst', 'analyst@finance.com', 'Data Analyst');
INSERT INTO projects (org_id, manager_id, title, budget, priority_level) VALUES (5, 5, 'Audit Report', 30000.00, 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, task_status) VALUES (5, 5, 'Data Cleansing', 'DONE');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'All records reconciled.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (5, 5, 'Analyst');