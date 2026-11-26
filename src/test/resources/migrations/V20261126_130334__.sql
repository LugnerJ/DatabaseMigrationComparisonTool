DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS application_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE application_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO application_user;

INSERT INTO departments (department_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (department_id, name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO user_profiles (user_id, username, email, department_id) VALUES (1, 'alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (user_id, username, email, department_id) VALUES (2, 'bob_mgr', 'bob@company.com', 1);
INSERT INTO projects (project_id, title, start_date, department_id, status) VALUES (101, 'Core Migration', '2023-01-01', 1, 'Active');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 101, 1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 101, 1, 'Index Optimization', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (3, 101, 1, 'Query Profiling', 3, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (4, 101, 1, 'Auth Setup', 1, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (5, 101, 1, 'Backup Logic', 2, 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (6, 101, 1, 'Logging Integration', 3, 12);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (7, 101, 1, 'Cache Strategy', 1, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (8, 101, 1, 'Validation Rules', 2, 6);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (9, 101, 1, 'Deployment Script', 1, 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (10, 101, 1, 'Unit Testing', 3, 30);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (11, 101, 1, 'API Documentation', 2, 25);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (12, 101, 1, 'Security Audit', 1, 50);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (13, 101, 1, 'Load Testing', 3, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (14, 101, 1, 'UAT Sessions', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (15, 101, 1, 'Final Release', 1, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (16, 101, 1, 'Monitoring Setup', 2, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (17, 101, 1, 'Alerting Config', 3, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (18, 101, 1, 'Data Scrubbing', 1, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (19, 101, 1, 'Patch Deployment', 2, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (20, 101, 1, 'User Training', 3, 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (21, 101, 1, 'Retrospective', 3, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (22, 101, 1, 'Knowledge Transfer', 2, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (23, 101, 1, 'Bug Triage', 1, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (24, 101, 1, 'Performance Tuning', 1, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (25, 101, 1, 'Code Review', 2, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (26, 101, 1, 'Refactoring', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (27, 101, 1, 'Dependency Update', 3, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (28, 101, 1, 'Version Control', 1, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (29, 101, 1, 'Feature Branching', 2, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (30, 101, 1, 'CI/CD Pipeline', 1, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (31, 101, 1, 'Pipeline Security', 1, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (32, 101, 1, 'Test Coverage', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (33, 101, 1, 'Regression Test', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (34, 101, 1, 'User Interface', 2, 25);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (35, 101, 1, 'Accessibility Fix', 3, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (36, 101, 1, 'Localization', 3, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (37, 101, 1, 'Internationalization', 3, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (38, 101, 1, 'Browser Support', 2, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (39, 101, 1, 'Cross-Platform', 3, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (40, 101, 1, 'Backend API', 1, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (41, 101, 1, 'Database Schema', 1, 30);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (42, 101, 1, 'Object Modeling', 1, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (43, 101, 1, 'Data Migration', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (44, 101, 1, 'Data Validation', 2, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (45, 101, 1, 'Error Handling', 1, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (46, 101, 1, 'Logging Service', 2, 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (47, 101, 1, 'Session Manager', 1, 12);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (48, 101, 1, 'Cache Provider', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (49, 101, 1, 'Message Queue', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (50, 101, 1, 'Integration Test', 1, 25);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (51, 101, 1, 'End-to-End Test', 1, 30);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (52, 101, 1, 'Smoke Testing', 2, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (53, 101, 1, 'Static Analysis', 3, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (54, 101, 1, 'Dynamic Analysis', 3, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (55, 101, 1, 'Dependency Audit', 2, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (56, 101, 1, 'License Review', 3, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (57, 101, 1, 'Documentation', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (58, 101, 1, 'Code Cleanup', 3, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (59, 101, 1, 'Tech Debt Fix', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (60, 101, 1, 'New Features', 1, 50);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (61, 101, 1, 'Refine UI/UX', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (62, 101, 1, 'Feedback Loop', 2, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (63, 101, 1, 'Bug Fixes', 1, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (64, 101, 1, 'Hotfix Release', 1, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (65, 101, 1, 'Patch Notes', 3, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (66, 101, 1, 'Release Planning', 1, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (67, 101, 1, 'Resource Plan', 2, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (68, 101, 1, 'Team Sync', 3, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (69, 101, 1, 'Client Meeting', 2, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (70, 101, 1, 'Sprint Planning', 1, 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (71, 101, 1, 'Backlog Refine', 2, 6);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (72, 101, 1, 'Design Sprint', 1, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (73, 101, 1, 'Prototype', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (74, 101, 1, 'Stakeholder Demo', 2, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (75, 101, 1, 'Requirement Spec', 1, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (76, 101, 1, 'Scope Definition', 1, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (77, 101, 1, 'Risk Assessment', 2, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (78, 101, 1, 'Cost Estimation', 3, 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (79, 101, 1, 'Schedule Sync', 3, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (80, 101, 1, 'Project Charter', 1, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (81, 101, 1, 'Goal Setting', 1, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (82, 101, 1, 'Milestone Setup', 2, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (83, 101, 1, 'Status Reports', 3, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (84, 101, 1, 'Progress Tracking', 2, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (85, 101, 1, 'Resource Allocation', 1, 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (86, 101, 1, 'Budget Monitoring', 2, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (87, 101, 1, 'Vendor Mgmt', 3, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (88, 101, 1, 'Stakeholder Sync', 2, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (89, 101, 1, 'Conflict Resolving', 3, 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (90, 101, 1, 'Task Delegation', 1, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (91, 101, 1, 'Team Building', 3, 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (92, 101, 1, 'Performance Review', 2, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (93, 101, 1, 'Skills Gap Analysis', 3, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (94, 101, 1, 'Hiring Support', 2, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (95, 101, 1, 'Onboarding', 3, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (96, 101, 1, 'Offboarding', 3, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (97, 101, 1, 'Leave Management', 3, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (98, 101, 1, 'Policy Drafting', 2, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (99, 101, 1, 'Legal Compliance', 1, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, estimated_hours) VALUES (100, 101, 1, 'Closure Tasks', 1, 10);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE departments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;