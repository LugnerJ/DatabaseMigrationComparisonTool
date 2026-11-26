DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    years_of_experience INTEGER DEFAULT 0,
    office_location VARCHAR(100),
    preferred_language VARCHAR(10),
    status_flags INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    description TEXT,
    category VARCHAR(100),
    audit_trail TEXT,
    metadata_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    work_hours_allocated INTEGER DEFAULT 40,
    hourly_rate NUMERIC(10, 2),
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_status VARCHAR(50),
    severity_rank INTEGER,
    dependency_task_id INTEGER,
    tags VARCHAR(255),
    internal_comments TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO users_profiles (username, email, department_code, office_location) VALUES ('admin_user', 'admin@company.com', 'MGMT', 'HQ');
INSERT INTO projects (project_name, budget, start_date, priority_level) VALUES ('Alpha Strategy', 50000.00, '2023-01-01', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Setup Infrastructure', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Define Schema', 'PENDING', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Data Migration', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Performance Tuning', 'PLANNED', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('User Acceptance', 'WAITING', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Cleanup', 'PLANNED', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Documentation', 'IN_PROGRESS', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Security Audit', 'PLANNED', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Backup Validation', 'PENDING', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Compliance Check', 'PLANNED', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Final Deployment', 'PLANNED', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Network Optimization', 'PLANNED', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Load Testing', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Code Review', 'PENDING', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Unit Testing', 'IN_PROGRESS', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Integration Testing', 'PENDING', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('System Validation', 'PLANNED', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Client Reporting', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Module Versioning', 'PLANNED', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Dependency Update', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('API Documentation', 'PENDING', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Frontend Build', 'IN_PROGRESS', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Cache Clear', 'PLANNED', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Database Vacuum', 'PLANNED', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Logging Enable', 'PLANNED', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Access Control Update', 'PENDING', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Batch Processing', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Index Optimization', 'PLANNED', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Query Refactoring', 'PENDING', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Storage Scaling', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Monitor Setup', 'IN_PROGRESS', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Alert Configuration', 'PENDING', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('SSL Certificate Renew', 'PLANNED', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Firewall Rules', 'PLANNED', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('User Training', 'PLANNED', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Manual Creation', 'PENDING', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Feedback Collection', 'PLANNED', 1);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Issue Triage', 'IN_PROGRESS', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Patch Management', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Feature Request Eval', 'PENDING', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('UI Design Update', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('UX Research', 'PLANNED', 4);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Prototype Review', 'PENDING', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Beta Testing', 'PLANNED', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Production Readiness', 'PLANNED', 5);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Data Sanitization', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Export Service Setup', 'PENDING', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Import validation', 'PLANNED', 3);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Webhook Config', 'PLANNED', 2);
INSERT INTO project_tasks (task_title, task_status, severity_rank) VALUES ('Notification System', 'IN_PROGRESS', 3)