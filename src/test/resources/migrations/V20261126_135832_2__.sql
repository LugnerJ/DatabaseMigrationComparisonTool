DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO user_profiles (user_id, username, email, department_id, is_active) VALUES (101, 'john_doe', 'john@company.com', 1, TRUE);
INSERT INTO user_profiles (user_id, username, email, department_id, is_active) VALUES (102, 'jane_smith', 'jane@company.com', 2, TRUE);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (501, 'Cloud Migration', 'IN_PROGRESS', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1001, 501, 'Setup Network', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1002, 501, 'Migrate DB', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1003, 501, 'Configure Security', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1004, 501, 'Testing', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1005, 501, 'Deployment', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1006, 501, 'Documentation', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1007, 501, 'Audit', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1008, 501, 'QA Review', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1009, 501, 'Final Sign-off', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1010, 501, 'Backup', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1011, 501, 'Monitoring', 50);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1012, 501, 'Scaling', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1013, 501, 'Optimization', 35);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1014, 501, 'Support', 100);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1015, 501, 'Cleanup', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1016, 501, 'User Training', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1017, 501, 'Access Control', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1018, 501, 'API Integration', 60);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1019, 501, 'Cache Setup', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1020, 501, 'Load Balancing', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1021, 501, 'Log Management', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1022, 501, 'Performance tuning', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1023, 501, 'UI Update', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1024, 501, 'Accessibility Check', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1025, 501, 'SEO Meta tags', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1026, 501, 'Localization', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1027, 501, 'Legal Review', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1028, 501, 'Compliance check', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1029, 501, 'Risk Assessment', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1030, 501, 'Disaster Recovery', 50);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1031, 501, 'Data Masking', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1032, 501, 'Encryption', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1033, 501, 'Key Management', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1034, 501, 'Identity Management', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1035, 501, 'SSO Setup', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1036, 501, 'Firewall Rules', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1037, 501, 'IDS Setup', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1038, 501, 'Vulnerability Scan', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1039, 501, 'Patching', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1040, 501, 'Incident Response', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1041, 501, 'Capacity Planning', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1042, 501, 'Resource Budgeting', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1043, 501, 'Team Sync', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1044, 501, 'External Comms', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1045, 501, 'Stakeholder Update', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1046, 501, 'Project Charter', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1047, 501, 'Scope Definition', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1048, 501, 'Stakeholder Interview', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1049, 501, 'Requirements Gathering', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1050, 501, 'Analysis', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1051, 501, 'Design Draft', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1052, 501, 'Review Session', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1053, 501, 'Prototype Build', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1054, 501, 'User Testing', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1055, 501, 'Fix Bugs', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1056, 501, 'Refine Features', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1057, 501, 'Prepare Releases', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1058, 501, 'Versioning', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1059, 501, 'Change Management', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1060, 501, 'Training Material', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1061, 501, 'Workshop', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1062, 501, 'Feedback Loop', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1063, 501, 'Final Adjustment', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1064, 501, 'Go-Live Prep', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1065, 501, 'Cutover', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1066, 501, 'Post-Migration Audit', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1067, 501, 'Stability Monitoring', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1068, 501, 'Issue Resolution', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1069, 501, 'Knowledge Transfer', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1070, 501, 'Close Project', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1071, 501, 'Archives', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1072, 501, 'Celebration', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1073, 501, 'Lessons Learned', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1074, 501, 'Project Report', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1075, 501, 'Final Meeting', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1076, 501, 'Final Approval', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1077, 501, 'Decommission old', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1078, 501, 'Cleanup storage', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1079, 501, 'Network shutdown', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1080, 501, 'DNS Update', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1081, 501, 'Final Health Check', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1082, 501, 'Final Cleanup', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1083, 501, 'Review report', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1084, 501, 'Sign-off', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1085, 501, 'Retire project', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1086, 501, 'Notify Users', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1087, 501, 'Update Wiki', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1088, 501, 'Update JIRA', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1089, 501, 'Archive Logs', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1090, 501, 'Close Tickets', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1091, 501, 'Final Review', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1092, 501, 'Prepare Deck', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1093, 501, 'Board Meeting', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1094, 501, 'Management Review', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1095, 501, 'Executive Summary', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1096, 501, 'Final Sign-off', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1097, 501, 'Release Note', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1098, 501, 'Post-mortem', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1099, 501, 'Team Retrospective', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1100, 501, 'Project Closure', 5);