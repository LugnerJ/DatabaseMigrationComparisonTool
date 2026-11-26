DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS test_user_01;
DROP ROLE IF EXISTS test_user_02;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE test_user_01 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE test_user_02 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO test_user_01;
GRANT developer_role TO test_user_02;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('alice_mgr', 'alice@company.com', 'Alice', 'Manager', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('bob_dev', 'bob@company.com', 'Bob', 'Developer', 1);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Alpha Project', 'Core infrastructure migration', '2024-01-01', 1, 'In Progress');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Database Schema Setup', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'API Integration', 2, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Testing Suite', 1, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Documentation', 3, 5);
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
INSERT INTO departments (name, location, budget, contact_email) VALUES ('Sales', 'Building C', 300000.00, 'sales@company.com');
INSERT INTO departments (name, location, budget, contact_email) VALUES ('Marketing', 'Building D', 200000.00, 'marketing@company.com');
INSERT INTO users_profiles (username, email, first_name, last_name, department_id, internal_code) VALUES ('charlie_sales', 'charlie@company.com', 'Charlie', 'Sales', 3, 'SAL-001');
INSERT INTO users_profiles (username, email, first_name, last_name, department_id, internal_code) VALUES ('diana_mkt', 'diana@company.com', 'Diana', 'Marketing', 4, 'MKT-001');
INSERT INTO projects (title, description, start_date, manager_id, status, progress_percentage) VALUES ('Market Expansion', 'Expand into new regions', '2024-03-01', 1, 'Planning', 10);
INSERT INTO projects (title, description, start_date, manager_id, status, progress_percentage) VALUES ('Q1 Review', 'Internal audit', '2024-04-01', 1, 'Planning', 5);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Sales Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (3, 4, 'Content Specialist');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Client Outreach', 1, 80, '2024-06-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Ad Copywriting', 2, 25, '2024-05-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Visual Assets', 1, 30, '2024-05-20 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Social Media Scheduling', 3, 10, '2024-05-25 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Performance Optimization', 2, 20, '2024-06-10 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Security Patching', 1, 10, '2024-06-12 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Refactoring', 3, 30, '2024-06-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Dependency Update', 2, 5, '2024-06-22 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Lead Qualification', 2, 40, '2024-06-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Contract Drafting', 1, 20, '2024-06-30 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Meeting Follow-up', 3, 15, '2024-07-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Brand Analysis', 1, 50, '2024-07-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Influencer Outreach', 2, 40, '2024-07-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Campaign Analytics', 3, 20, '2024-07-20 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Final Report Generation', 1, 10, '2024-07-30 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Deployment Pipeline', 1, 25, '2024-08-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Load Balancing', 2, 20, '2024-08-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Cloud Provisioning', 1, 30, '2024-08-10 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Monitoring Setup', 3, 15, '2024-08-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Regional Meeting', 1, 5, '2024-08-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Client Presentation', 1, 10, '2024-08-25 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Negotiation Strategy', 2, 15, '2024-08-30 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Feedback Survey', 3, 5, '2024-09-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Community Engagement', 2, 20, '2024-09-10 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Conversion Tracking', 1, 15, '2024-09-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'A/B Testing', 2, 25, '2024-09-20 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Version Control Cleanup', 3, 5, '2024-09-25 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Database Indexing', 1, 15, '2024-09-28 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Cache Implementation', 2, 20, '2024-10-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Regional Workshop', 1, 20, '2024-10-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Strategy Manual', 2, 10, '2024-10-10 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Brand Style Guide', 1, 15, '2024-10-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Video Production', 2, 30, '2024-10-20 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'API Documentation', 3, 10, '2024-10-25 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Client Onboarding', 1, 25, '2024-10-30 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Email Campaign', 2, 15, '2024-11-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Market Research', 1, 40, '2024-11-05 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Security Audit', 1, 20, '2024-11-10 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Pipeline Review', 2, 10, '2024-11-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Logo Redesign', 3, 20, '2024-11-20 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Print Collateral', 2, 10, '2024-11-25 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'User Acceptance Test', 1, 15, '2024-12-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Sales Training', 2, 20, '2024-12-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Year End Review', 3, 10, '2024-12-10 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Production Deployment', 1, 5, '2024-12-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Performance Review', 2, 5, '2024-12-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Strategy Planning', 1, 25, '2024-12-25 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Project Debrief', 3, 5, '2024-12-30 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Quarterly Planning', 2, 15, '2025-01-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Annual Audit', 1, 20, '2025-01-10 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Backlog Cleanup', 3, 10, '2025-01-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'New Market Analysis', 2, 20, '2025-01-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Influencer Database', 3, 10, '2025-01-25 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Infrastructure Audit', 1, 15, '2025-01-30 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Lead Outreach', 2, 20, '2025-02-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Digital Campaign', 1, 25, '2025-02-05 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Code Coverage Improvement', 2, 20, '2025-02-10 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Prospect Research', 3, 10, '2025-02-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Analytics Review', 2, 10, '2025-02-20 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'CI/CD Pipeline Fix', 1, 10, '2025-02-25 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Client Survey', 3, 5, '2025-02-28 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Content Calendar', 2, 15, '2025-03-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Log Management', 3, 10, '2025-03-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Sales Forecast', 1, 20, '2025-03-10 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Growth Strategy', 1, 30, '2025-03-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Technical Debt Repayment', 2, 40, '2025-03-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Competitor Analysis', 3, 15, '2025-03-25 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Partnership Outreach', 2, 20, '2025-03-30 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Load Test', 1, 15, '2025-04-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Contract Renewal', 1, 10, '2025-04-05 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Brand Positioning', 2, 20, '2025-04-10 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Scalability Study', 3, 25, '2025-04-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (2, 3, 'Revenue Reporting', 2, 15, '2025-04-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (3, 4, 'Campaign Review', 3, 10, '2025-04-25 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours, deadline) VALUES (1, 2, 'Final Release', 1, 5, '2025-04-30 17:00:00');