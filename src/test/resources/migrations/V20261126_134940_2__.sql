DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    phone_number TEXT
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    tax_id TEXT UNIQUE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_assignment TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending'
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO companies (name, industry) VALUES ('Tech Corp', 'Software');
INSERT INTO company_departments (company_id, department_name) VALUES (1, 'Engineering');
INSERT INTO projects (department_id, project_name, budget) VALUES (1, 'Alpha Project', 50000.00);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initial Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Database Schema');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'API Design');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Unit Tests');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Integration Tests');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Deployment Prep');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Code Review');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Documentation');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security Audit');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Performance Tuning');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'User Acceptance');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Final Release');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Post Mortem');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cleanup');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Archiving');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Knowledge Transfer');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Resource Planning');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Vendor Management');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Client Communication');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Quality Assurance');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Risk Assessment');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Compliance Check');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Market Analysis');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Budget Approval');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Hardware Procurement');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Software Licensing');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Network Configuration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Server Provisioning');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Data Migration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Backup Strategy');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Disaster Recovery');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Monitoring Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Logging Implementation');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Error Handling');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Authentication Logic');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Authorization Logic');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Session Management');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Caching Strategy');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'CDN Integration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Email Integration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'SMS Integration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Payment Gateway');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Reporting Engine');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Dashboard Creation');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Analytics Integration');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'UI Component Library');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Accessibility Review');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Localization Prep');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'SEO Optimization');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Load Testing');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security Hardening');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Dependency Update');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'CI/CD Pipeline');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Staging Environment');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Production Readiness');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Hotfix Procedure');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Maintenance Schedule');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Support Ticket System');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Feedback Loop');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Training Material');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Internal Wiki');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Code Standards');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Branching Strategy');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Commit Guidelines');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Release Notes');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Changelog Management');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Versioning Policy');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Conflict Resolution');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Meeting Cadence');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Standup Routine');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Retrospective');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Planning Session');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Backlog Grooming');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Sprint Goals');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Story Pointing');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Velocity Tracking');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Burn-down Chart');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Feature Flagging');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'A/B Testing');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Data Sanitization');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Encryption at Rest');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Transit Encryption');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Identity Provider Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'OAuth Implementation');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Role Based Access');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Trails');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Regulatory Compliance');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Data Retention Policy');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'GDPR Compliance');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cookie Policy');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Privacy Shield');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Terms of Service');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'EULA Review');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'IP Protection');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Contract Review');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Final Sign Off');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Project Closure')