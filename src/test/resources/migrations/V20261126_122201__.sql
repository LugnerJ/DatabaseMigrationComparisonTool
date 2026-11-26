DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_bob;
DROP ROLE IF EXISTS app_user_alice;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    salary_grade INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    user_id INTEGER REFERENCES user_profiles(id),
    project_id INTEGER REFERENCES projects(id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(500),
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user_alice;
GRANT developer_role TO app_user_bob;

INSERT INTO departments (name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, office_location) VALUES ('Human Resources', 'Building B');
INSERT INTO user_profiles (username, email, department_id, salary_grade) VALUES ('alice_mgr', 'alice@company.com', 1, 10);
INSERT INTO user_profiles (username, email, department_id, salary_grade) VALUES ('bob_dev', 'bob@company.com', 1, 5);
INSERT INTO projects (name, budget, start_date, department_id) VALUES ('Database Migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, department_id) VALUES ('Internal Portal', 20000.00, '2023-06-01', 1);
INSERT INTO project_members (user_id, project_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (user_id, project_id, role_assigned) VALUES (2, 1, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Setup Tables', 'In Progress', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Write Queries', 'Pending', 2, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Security Audit', 'Pending', 1, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Design UI', 'Completed', 3, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Implement Auth', 'In Progress', 1, 25);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Review Code', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Documentation', 'Pending', 3, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 1, 'Deployment', 'Pending', 1, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Optimizing Indexes', 'Pending', 1, 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 1, 'User Training', 'Pending', 2, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Testing', 'Pending', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Final Review', 'Pending', 3, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Cleanup', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'QA Phase 1', 'Pending', 2, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'QA Phase 2', 'Pending', 1, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 1, 'Release Prep', 'Pending', 1, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Post Mortem', 'Pending', 3, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Fixing Bugs', 'Pending', 1, 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Write Reports', 'Pending', 2, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Refactor CSS', 'Pending', 3, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'API Docs', 'Pending', 2, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Version Control', 'Pending', 1, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Stakeholder Sync', 'Pending', 1, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Unit Tests', 'Pending', 2, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Integration Tests', 'Pending', 1, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Deploy to Staging', 'Pending', 1, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Approval', 'Pending', 1, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Final Polish', 'Pending', 3, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Backup Config', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Security Patch', 'Pending', 1, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Team Meeting', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Code Formatting', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Error Handling', 'Pending', 2, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Logging', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Client Sync', 'Pending', 1, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Image Opt', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Refactor DB', 'Pending', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Optimize Assets', 'Pending', 2, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Project Review', 'Pending', 2, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Favicon', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Cache Setup', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'SEO Meta', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Resource Plan', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Analytics', 'Pending', 2, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Connection Pool', 'Pending', 1, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Session Mgmt', 'Pending', 2, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Audit Log', 'Pending', 2, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Validation', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Query Plan', 'Pending', 1, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Auth Middleware', 'Pending', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Risk Assessment', 'Pending', 1, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Error Pages', 'Pending', 3, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Deadlock Check', 'Pending', 1, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Form Sanitization', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Closure Docs', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Email Templates', 'Pending', 2, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'DB Integrity', 'Pending', 1, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Redirects', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Project Signoff', 'Pending', 1, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Accessibility', 'Pending', 2, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Data Export', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Print CSS', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Final Archiving', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Favicon Update', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Cleanup Logs', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Performance Test', 'Pending', 1, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Manager Review', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Bug Triage', 'Pending', 1, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Schema Sync', 'Pending', 1, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Style Guide', 'Pending', 3, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Stakeholder Demo', 'Pending', 1, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Icon Set', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Index Analysis', 'Pending', 1, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Responsive Layout', 'Pending', 2, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Budget Review', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Mobile Fix', 'Pending', 1, 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Stored Procs', 'Pending', 2, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Browser Support', 'Pending', 2, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Risk Mitigation', 'Pending', 1, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Feature Toggle', 'Pending', 2, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Data Migration', 'Pending', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Cleanup Assets', 'Pending', 3, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Final Cleanup', 'Pending', 3, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'User Manual', 'Pending', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Query Refactor', 'Pending', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Client Review', 'Pending', 1, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Closure Meeting', 'Pending', 2, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'System Tuning', 'Pending', 1, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 2, 'Final Release', 'Pending', 1, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Deploy Prod', 'Pending', 1, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1, 1, 'Post Mortem Report', 'Pending', 2, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (2, 2, 'Project Completion', 'Pending', 1, 1)