DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    budget_limit DECIMAL(15, 2)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    social_handle VARCHAR(100),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status_code VARCHAR(20)
);
INSERT INTO organizations (org_id, name) VALUES (1, 'Global Tech Solutions');
INSERT INTO organization_departments (dept_id, org_id, dept_name, budget_limit) VALUES (10, 1, 'Engineering', 500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO employee_profiles (profile_id, emp_id, bio) VALUES (1, 1, 'Senior Software Engineer');
INSERT INTO projects (project_id, org_id, title, priority_level) VALUES (100, 1, 'Cloud Migration', 1);
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (500, 100, 1, 'Lead Architect');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1000, 100, 'Design Phase', 40, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1001, 100, 'Infrastructure Setup', 80, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1002, 100, 'Security Review', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1003, 100, 'Load Testing', 30, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1004, 100, 'Database Migration', 100, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1005, 100, 'QA Testing', 60, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1006, 100, 'Final Deployment', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1007, 100, 'User Training', 15, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1008, 100, 'Documentation', 25, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1009, 100, 'API Integration', 50, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1010, 100, 'Performance Tuning', 40, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1011, 100, 'Backups', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1012, 100, 'Monitoring Setup', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1013, 100, 'Alerts Config', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1014, 100, 'Logging', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1015, 100, 'Audit', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1016, 100, 'Compliance', 30, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1017, 100, 'Firewall Rules', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1018, 100, 'VPC Setup', 15, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1019, 100, 'IAM Configuration', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1020, 100, 'Certificate Provisioning', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1021, 100, 'Load Balancer', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1022, 100, 'Auto Scaling', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1023, 100, 'Cache Implementation', 15, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1024, 100, 'Static Assets', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1025, 100, 'CDN Configuration', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1026, 100, 'Health Checks', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1027, 100, 'Data Sync', 40, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1028, 100, 'Schema Validation', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1029, 100, 'Cleanup Old Data', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1030, 100, 'Post Migration Validation', 30, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1031, 100, 'Final Sign Off', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1032, 100, 'Project Closure', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1033, 100, 'Lessons Learned', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1034, 100, 'Project Archiving', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1035, 100, 'Feedback Loop', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1036, 100, 'Stakeholder Report', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1037, 100, 'Financial Report', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1038, 100, 'Project Presentation', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1039, 100, 'Celebrate Success', 2, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1040, 100, 'Team Debrief', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1041, 100, 'Knowledge Transfer', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1042, 100, 'Offboarding', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1043, 100, 'Resource Release', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1044, 100, 'License Audit', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1045, 100, 'Vendor Cleanup', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1046, 100, 'Asset Disposal', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1047, 100, 'Decommissioning', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1048, 100, 'Final Log Review', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1049, 100, 'Backup Verification', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1050, 100, 'System Shutdown', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1051, 100, 'Environment Reset', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1052, 100, 'Final Cleanup', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1053, 100, 'Post-Project Support', 50, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1054, 100, 'Maintenance Handover', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1055, 100, 'Operations Guide', 15, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1056, 100, 'Technical Manual', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1057, 100, 'Service Desk Brief', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1058, 100, 'On-call Rotation', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1059, 100, 'Escalation Path', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1060, 100, 'SLA Definition', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1061, 100, 'KPI Dashboard', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1062, 100, 'Alert Rules', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1063, 100, 'Dashboards Config', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1064, 100, 'Notification Channel', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1065, 100, 'Incident Response', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1066, 100, 'Problem Mgmt', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1067, 100, 'Change Mgmt', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1068, 100, 'Release Mgmt', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1069, 100, 'Configuration Mgmt', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1070, 100, 'Asset Tracking', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1071, 100, 'License Tracking', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1072, 100, 'Capacity Planning', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1073, 100, 'Scalability Review', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1074, 100, 'Availability Audit', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1075, 100, 'Disaster Recovery', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1076, 100, 'Business Continuity', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1077, 100, 'Risk Assessment', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1078, 100, 'Threat Modeling', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1079, 100, 'Vulnerability Scan', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1080, 100, 'Penetration Test', 20, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1081, 100, 'Hardening', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1082, 100, 'Patch Management', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1083, 100, 'Access Audit', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1084, 100, 'Role Review', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1085, 100, 'Policy Review', 5, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1086, 100, 'Regulatory Check', 10, 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, status_code) VALUES (1087, 100, 'Final Wrap Up', 10, 'PENDING');
GRANT SELECT ON organizations TO junior_user;
GRANT SELECT ON organization_departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT ALL ON ALL TABLES IN SCHEMA public TO manager_role