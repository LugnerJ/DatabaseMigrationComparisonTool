DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_viewer;
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(50),
    tax_id VARCHAR(50),
    contact_email VARCHAR(255)
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    birth_date DATE,
    department VARCHAR(100),
    salary INTEGER,
    job_title VARCHAR(100),
    hire_date DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES users_profiles(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hourly_rate NUMERIC(10, 2)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completion_percentage INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    assignment_notes TEXT
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
INSERT INTO organizations (name, industry, region) VALUES ('Tech Corp', 'Software', 'North America');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (1, 'john_doe', 'john@tech.com', 'Dev');
INSERT INTO projects (org_id, title, budget, status) VALUES (1, 'Cloud Migration', 50000.00, 'Active');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (1, 'Database Setup', 0);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting now');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO organizations (name, industry, region) VALUES ('Health Solutions', 'Healthcare', 'Europe');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (2, 'jane_smith', 'jane@health.com', 'Analyst');
INSERT INTO projects (org_id, title, budget, status) VALUES (2, 'EHR Integration', 150000.00, 'Pending');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (2, 'API Mapping', 0);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Waiting for docs');
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO organizations (name, industry, region) VALUES ('Fin Services', 'Finance', 'Asia');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (3, 'mark_twain', 'mark@finance.com', 'Lead');
INSERT INTO projects (org_id, title, budget, status) VALUES (3, 'Audit Automation', 75000.00, 'In-Progress');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (3, 'Data Cleaning', 20);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Progress steady');
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO organizations (name, industry, region) VALUES ('Retail Hub', 'E-commerce', 'Global');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (4, 'sara_lane', 'sara@retail.com', 'Manager');
INSERT INTO projects (org_id, title, budget, status) VALUES (4, 'Inventory Overhaul', 200000.00, 'Active');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (4, 'Vendor Portal', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Need resources');
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 4);
INSERT INTO organizations (name, industry, region) VALUES ('Media Group', 'Publishing', 'Americas');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (5, 'peter_parker', 'peter@media.com', 'Editor');
INSERT INTO projects (org_id, title, budget, status) VALUES (5, 'Editorial Workflow', 30000.00, 'Planned');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (5, 'Layout Design', 0);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Reviewing templates');
INSERT INTO project_assignments (task_id, user_id) VALUES (5, 5);
INSERT INTO organizations (name, industry, region) VALUES ('Energy Grid', 'Utilities', 'Europe');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (6, 'bruce_wayne', 'bruce@energy.com', 'Architect');
INSERT INTO projects (org_id, title, budget, status) VALUES (6, 'Solar Grid', 500000.00, 'Active');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (6, 'Wiring Analysis', 50);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 6, 'Critical path');
INSERT INTO project_assignments (task_id, user_id) VALUES (6, 6);
INSERT INTO organizations (name, industry, region) VALUES ('Logic Systems', 'Consulting', 'North America');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (7, 'clark_kent', 'clark@logic.com', 'Consultant');
INSERT INTO projects (org_id, title, budget, status) VALUES (7, 'Client Analysis', 45000.00, 'Completed');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (7, 'Survey Audit', 100);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 7, 'Final review done');
INSERT INTO project_assignments (task_id, user_id) VALUES (7, 7);
INSERT INTO organizations (name, industry, region) VALUES ('Ocean Logistics', 'Shipping', 'Global');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (8, 'diana_prince', 'diana@shipping.com', 'Director');
INSERT INTO projects (org_id, title, budget, status) VALUES (8, 'Fleet Renewal', 900000.00, 'Active');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (8, 'Route Modeling', 30);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 8, 'Ongoing');
INSERT INTO project_assignments (task_id, user_id) VALUES (8, 8);
INSERT INTO organizations (name, industry, region) VALUES ('Green Earth', 'Environment', 'Europe');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (9, 'barry_allen', 'barry@earth.com', 'Researcher');
INSERT INTO projects (org_id, title, budget, status) VALUES (9, 'Forest Restoration', 120000.00, 'Active');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (9, 'Site Inspection', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 9, 'First batch complete');
INSERT INTO project_assignments (task_id, user_id) VALUES (9, 9);
INSERT INTO organizations (name, industry, region) VALUES ('Aero Dynamics', 'Aerospace', 'Asia');
INSERT INTO users_profiles (org_id, username, email, job_title) VALUES (10, 'hal_jordan', 'hal@aero.com', 'Pilot');
INSERT INTO projects (org_id, title, budget, status) VALUES (10, 'Testing Phase', 800000.00, 'In-Progress');
INSERT INTO project_tasks (project_id, task_name, completion_percentage) VALUES (10, 'Simulations', 60);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 10, 'High velocity');
INSERT INTO project_assignments (task_id, user_id) VALUES (10, 10);