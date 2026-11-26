DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS admin_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-15', 85000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2022-06-01', 95000, 'Full-time');
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Migration Alpha', 'Database schema migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Draft Schema', 'Write initial SQL', '2024-02-01', TRUE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Implement Roles', 'Create user permissions', '2024-02-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Testing', 'Run integration tests', '2024-03-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Documentation', 'Write technical docs', '2024-03-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Deployment', 'Release to production', '2024-04-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Post-Migration Cleanup', 'Remove temp files', '2024-04-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Audit', 'Perform security audit', '2024-05-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Training', 'Onboard team', '2024-05-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Handover', 'Close tickets', '2024-06-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Feedback', 'Client feedback meeting', '2024-06-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Finalization', 'Project closure', '2024-07-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Archive', 'Archive project data', '2024-07-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Backup', 'Full database backup', '2024-08-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Patching', 'Apply final patches', '2024-08-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Reporting', 'Performance report', '2024-09-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Support', 'Tier 2 transition', '2024-09-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Review', 'Lessons learned', '2024-10-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Cleanup', 'Clear temporary tables', '2024-10-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Cleanup2', 'Clear temp staging', '2024-11-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Cleanup3', 'Clear log files', '2024-11-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'Cleanup4', 'Optimize space', '2024-12-01', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'FinalCheck', 'System integrity check', '2024-12-15', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'FinalCleanup', 'Final server cleanup', '2024-12-31', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'ReviewStats', 'Evaluate final performance', '2025-01-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'CheckBudget', 'Budget report', '2025-01-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'ReportGen', 'System health summary', '2025-02-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'TeamReview', 'HR evaluation', '2025-02-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'LicenseUpdate', 'Check software licenses', '2025-03-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'SecurityScan', 'Update vulnerability scans', '2025-03-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'PatchAudit', 'Review security patches', '2025-04-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'BackupValidation', 'Test restore integrity', '2025-04-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'NetworkTest', 'Latency checks', '2025-05-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'DBTune', 'Vacuum and index analysis', '2025-05-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'AppTune', 'Cache optimization', '2025-06-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'CloudConfig', 'Update environment vars', '2025-06-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'AccessAudit', 'Revoke unused permissions', '2025-07-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'UpdateReadme', 'Update docs', '2025-07-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'RefreshTokens', 'Rotate OAuth keys', '2025-08-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'RotateCerts', 'Update SSL certs', '2025-08-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'MonitorLog', 'Analyze error spikes', '2025-09-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'HealthCheck', 'Check service uptime', '2025-09-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'VersionBump', 'Update package.json', '2025-10-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'DependencyUpdate', 'NPM Audit fix', '2025-10-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'LoadTest', 'Stress test service', '2025-11-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'UIRevision', 'Update frontend assets', '2025-11-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'APIDocs', 'Update Swagger file', '2025-12-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'CI/CDOptimize', 'Reduce build times', '2025-12-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'SecretRefresh', 'Rotate DB passwords', '2026-01-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'DBHealth', 'Storage capacity report', '2026-01-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'UserSupport', 'Check support desk', '2026-02-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'IncidentResponse', 'Mock drill', '2026-02-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'ComplianceCheck', 'GDPR review', '2026-03-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'CodeRefactor', 'Clean old service code', '2026-03-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'SchemaUpdate', 'Final database schema fix', '2026-04-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'LogAggregation', 'Enable centralized logging', '2026-04-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'TestAutomation', 'Enable unit testing suite', '2026-05-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'EndUserDocs', 'Draft help guide', '2026-05-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'DevTraining', 'Lead team workshop', '2026-06-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'PerformanceAudit', 'Latency bottleneck review', '2026-06-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'ReleaseCheck', 'Verify release candidate', '2026-07-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'DeploymentPlan', 'Draft rollback steps', '2026-07-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'ProductionCheck', 'Check environment variable', '2026-08-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'UserOnboarding', 'Create initial dummy data', '2026-08-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'SystemAudit', 'System logs audit', '2026-09-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'BugSquash', 'Close all backlog items', '2026-09-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'TechDebt', 'Pay down small debts', '2026-10-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'FeedbackSession', 'Analyze user feedback', '2026-10-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'FinalRelease', 'Release tag v1.0.0', '2026-11-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'MarketingLaunch', 'Send newsletters', '2026-11-15', FALSE, 1);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'RetentionCheck', 'Analyze retention rate', '2026-12-01', FALSE, 2);
INSERT INTO project_tasks (project_id, title, description, due_date, completed, assigned_to) VALUES (1, 'AnnualAudit', 'Final year audit', '2026-12-15', FALSE, 1);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DEPT-000';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);