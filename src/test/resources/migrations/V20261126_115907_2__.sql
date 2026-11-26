DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100) UNIQUE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    headcount_capacity INTEGER
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    employee_status VARCHAR(50),
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(500),
    priority_level INTEGER,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
INSERT INTO organizations (org_id, org_name, tax_identifier) VALUES (1, 'Global Tech Solutions', 'TAX-99887766');
INSERT INTO departments (dept_id, org_id, dept_name, budget_limit) VALUES (1, 1, 'Engineering', 500000.00);
INSERT INTO user_profiles (user_id, username, email, dept_id) VALUES (101, 'jdoe', 'jdoe@example.com', 1);
INSERT INTO projects (project_id, org_id, project_name) VALUES (500, 1, 'Migration Project 2024');
INSERT INTO project_members (member_id, project_id, user_id, role_description) VALUES (1, 500, 101, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1001, 500, 101, 'Database Schema Redesign', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1002, 500, 101, 'Integrate Legacy Auth', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1003, 500, 101, 'Write Documentation', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1004, 500, 101, 'Initial Testing', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1005, 500, 101, 'Performance Tuning', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1006, 500, 101, 'Deployment Preparation', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1007, 500, 101, 'Security Audit', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1008, 500, 101, 'UI Component Library', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1009, 500, 101, 'API Integration', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1010, 500, 101, 'Refactoring Utilities', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1011, 500, 101, 'Fix Build Scripts', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1012, 500, 101, 'Update Dependencies', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1013, 500, 101, 'Cleanup Temp Tables', 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1014, 500, 101, 'Optimize Index Usage', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1015, 500, 101, 'User Role Validation', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1016, 500, 101, 'Error Handling Review', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1017, 500, 101, 'Prepare Migration Rollback', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1018, 500, 101, 'Final UAT Sync', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1019, 500, 101, 'Data Consistency Validation', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1020, 500, 101, 'Release Note Compilation', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1021, 500, 101, 'Stakeholder Feedback Loop', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1022, 500, 101, 'Post-Launch Support Plan', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1023, 500, 101, 'Cloud Infrastructure Setup', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1024, 500, 101, 'Database Backup Policy', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1025, 500, 101, 'Team Communication Bridge', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1026, 500, 101, 'CI/CD Pipeline Fixes', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1027, 500, 101, 'Environment Parity Checks', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1028, 500, 101, 'Third-party API Keys', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1029, 500, 101, 'Internal Compliance Review', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1030, 500, 101, 'Archive Old Assets', 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1031, 500, 101, 'Redundant Code Removal', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1032, 500, 101, 'Memory Leak Investigation', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1033, 500, 101, 'Session Management Logic', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1034, 500, 101, 'Asset Minification', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1035, 500, 101, 'Unit Testing Expansion', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1036, 500, 101, 'Integration Test Scripting', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1037, 500, 101, 'Load Test Simulation', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1038, 500, 101, 'Latency Optimization', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1039, 500, 101, 'Database Partition Planning', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1040, 500, 101, 'Key Performance Indicators', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1041, 500, 101, 'Dashboard Mockups', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1042, 500, 101, 'Metric Aggregation Logic', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1043, 500, 101, 'Query Profiling', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1044, 500, 101, 'Table Bloat Analysis', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1045, 500, 101, 'Transaction Integrity Check', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1046, 500, 101, 'Audit Log Implementation', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1047, 500, 101, 'Security Header Configuration', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1048, 500, 101, 'Cross-site Scripting Mitigation', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1049, 500, 101, 'SQL Injection Prevention', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_level) VALUES (1050, 500, 101, 'Final Cleanup Complete', 5);