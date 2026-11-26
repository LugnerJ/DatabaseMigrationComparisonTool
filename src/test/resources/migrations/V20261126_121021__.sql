DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INT
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    assigned_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'D1');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'D1');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 101);
INSERT INTO project_members VALUES (1, 1, 102, 'Lead Developer', '2023-01-05 09:00:00');
INSERT INTO project_tasks VALUES (1001, 1, 'Architecture Design', 1, '2023-02-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1002, 1, 'Database Setup', 1, '2023-02-15 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1003, 1, 'API Integration', 2, '2023-03-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1004, 1, 'UI Components', 3, '2023-04-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1005, 1, 'Security Audit', 1, '2023-05-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1006, 1, 'Performance Testing', 2, '2023-06-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1007, 1, 'User Acceptance', 3, '2023-07-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1008, 1, 'Documentation', 4, '2023-08-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1009, 1, 'Deployment Prep', 1, '2023-09-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1010, 1, 'Go Live', 1, '2023-10-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1011, 1, 'Cleanup', 5, '2023-11-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1012, 1, 'Post-Mortem', 4, '2023-12-01 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1013, 1, 'Final Review', 2, '2023-12-15 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1014, 1, 'Closure', 1, '2023-12-30 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1015, 1, 'Reporting', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1016, 1, 'Support Handover', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1017, 1, 'Infrastructure Scale', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1018, 1, 'Backup Strategy', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1019, 1, 'Monitoring Setup', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1020, 1, 'Alerting Config', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1021, 1, 'Log Rotation', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1022, 1, 'Data Retention', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1023, 1, 'Compliance Check', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1024, 1, 'Training', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1025, 1, 'Knowledge Base', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1026, 1, 'Team Meeting', 5, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1027, 1, 'Retrospective', 5, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1028, 1, 'Project Signoff', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1029, 1, 'Financial Review', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1030, 1, 'Resource Release', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1031, 1, 'Asset Recovery', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1032, 1, 'Contract Review', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1033, 1, 'Vendor Management', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1034, 1, 'Stakeholder Feedback', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1035, 1, 'Executive Summary', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1036, 1, 'Internal Audit', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1037, 1, 'Regulatory Filing', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1038, 1, 'PR Release', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1039, 1, 'Client Notification', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1040, 1, 'Publicity Campaign', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1041, 1, 'Social Media Blast', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1042, 1, 'Website Update', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1043, 1, 'Email Campaign', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1044, 1, 'Newsletter Draft', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1045, 1, 'Blog Post', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1046, 1, 'Case Study', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1047, 1, 'Video Demo', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1048, 1, 'Tutorial Series', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1049, 1, 'User Manual Update', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1050, 1, 'Onboarding Setup', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1051, 1, 'Tool Integration', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1052, 1, 'License Management', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1053, 1, 'Security Patching', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1054, 1, 'Bug Fixes', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1055, 1, 'Feature Request List', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1056, 1, 'Roadmap Planning', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1057, 1, 'Capacity Planning', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1058, 1, 'Risk Assessment', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1059, 1, 'Issue Logging', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1060, 1, 'Change Management', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1061, 1, 'Version Control', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1062, 1, 'CI/CD Pipeline', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1063, 1, 'Automated Testing', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1064, 1, 'Code Review', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1065, 1, 'Pair Programming', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1066, 1, 'Knowledge Sharing', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1067, 1, 'Mentorship', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1068, 1, 'Training Sessions', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1069, 1, 'Workshops', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1070, 1, 'Conference Talk', 5, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1071, 1, 'White Paper', 5, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1072, 1, 'Strategic Planning', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1073, 1, 'Market Research', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1074, 1, 'Competitor Analysis', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1075, 1, 'SWOT Analysis', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1076, 1, 'Budget Forecasting', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1077, 1, 'Resource Allocation', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1078, 1, 'Performance Metrics', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1079, 1, 'KPI Definition', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1080, 1, 'Reporting Automation', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1081, 1, 'Dashboard Creation', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1082, 1, 'Data Cleansing', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1083, 1, 'Data Migration', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1084, 1, 'Integrity Checks', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1085, 1, 'Validation Rules', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1086, 1, 'Error Handling', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1087, 1, 'Logging Implementation', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1088, 1, 'Audit Trails', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1089, 1, 'User Access Review', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1090, 1, 'Policy Updates', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1091, 1, 'Compliance Training', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1092, 1, 'Legal Review', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1093, 1, 'HR Coordination', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1094, 1, 'Facility Planning', 4, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1095, 1, 'Equipment Procurement', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1096, 1, 'Software Licensing', 2, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1097, 1, 'Hardware Setup', 3, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1098, 1, 'Network Configuration', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1099, 1, 'Firewall Rules', 1, '2023-12-31 17:00:00', FALSE);
INSERT INTO project_tasks VALUES (1100, 1, 'Load Balancing', 1, '2023-12-31 17:00:00', FALSE);