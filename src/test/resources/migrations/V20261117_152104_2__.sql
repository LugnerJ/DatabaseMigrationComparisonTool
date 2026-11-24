DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS new_app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE new_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    founded_year INTEGER,
    tax_id TEXT UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES company_departments(department_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    status TEXT DEFAULT 'pending',
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO new_app_user;

INSERT INTO companies (name, founded_year, tax_id) VALUES ('Tech Corp', 2010, 'TX-1001');
INSERT INTO company_departments (company_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Floor 1');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com', '2020-01-01');
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience) VALUES (1, 'Senior Backend Developer', ARRAY['Java', 'Python', 'SQL'], 5);
INSERT INTO projects (title, description, deadline, department_id) VALUES ('Migration Project', 'Database migration task', '2025-12-31', 1);
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Initial Schema Design', 1, 'in-progress', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Constraint Validation', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Permission Setup', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Backup Strategy', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Monitoring Setup', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Indexing Strategy', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Security Audit', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'User Management', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Log Configuration', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cloud Deployment', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cleanup Old Data', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Review', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Documentation', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Test Migration', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Prod Deployment', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Performance Testing', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Capacity Planning', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Failover Testing', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Post-Migration Sweep', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Release Note Creation', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Verification', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Close Tickets', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Archive Logs', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Update Wiki', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Stakeholder Briefing', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cleanup Temp Tables', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Validate Constraints', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Optimize Queries', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Archiving', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Team Debrief', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Close Migration Phase', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Prepare Next Phase', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Budget Reconciliation', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'License Management', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Asset Tracking', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Inventory Update', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Update Contact List', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Review Dependencies', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Evaluate Vendor API', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Patch Management', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Environment Sync', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'CI/CD Pipeline', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Automated Test Run', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Static Code Analysis', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Code Coverage Check', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Refactor Legacy Code', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Modularize Components', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'API Documentation', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Unit Test Writing', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Integration Testing', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Performance Baseline', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Load Test Scenarios', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Stress Test Execution', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Analyze Bottlenecks', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Database Tuning', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cache Optimization', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Review Network Latency', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Optimize Indexing', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Security Patch Update', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Log Retention Review', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Disk Cleanup', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Backup Verification', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Disaster Recovery Drill', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'User Training', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Admin Guide Update', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Support Ticket Audit', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Customer Feedback Review', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Feature Request Triaging', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Product Roadmap Sync', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Release Planning', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'QA Sign-off', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Pre-prod Verification', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cutover Strategy', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Rollback Plan Review', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Emergency Contacts Update', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Sign-off', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Deployment Preparation', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Go-Live Execution', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Post-Go-Live Support', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'System Health Check', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Monitor Resource Usage', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Optimize Resource Pool', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Update Monitoring Dashboard', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Review Alert Rules', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Email Notification Fix', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Database Maintenance Task', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Backup Rotation', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Log Aggregation', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Security Review Meeting', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Project Closure Celebration', 5, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Archiving Documentation', 1, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Knowledge Transfer', 2, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Update Security Protocol', 3, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Final Archival Task', 4, 'pending', 1);
INSERT INTO project_tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Cleanup', 5, 'pending', 1)