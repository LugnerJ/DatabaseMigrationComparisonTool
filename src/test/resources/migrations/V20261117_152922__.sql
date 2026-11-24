DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    middle_name VARCHAR(100),
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT,
    department VARCHAR(100),
    priority INTEGER,
    tags TEXT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    contribution_score INTEGER,
    access_level VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    category VARCHAR(50),
    complexity_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    feedback TEXT,
    internal_ref_code VARCHAR(50),
    sequence_order INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    is_billable BOOLEAN DEFAULT TRUE,
    version_number INTEGER,
    archived_at TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;
INSERT INTO users_profiles (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO projects (project_id, project_name, owner_id) VALUES (101, 'Alpha Project', 1);
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (501, 101, 1, 'Manager');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1001, 101, 1, 'Initial Setup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1002, 101, 1, 'Documentation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1003, 101, 1, 'Integration');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1004, 101, 1, 'Security Audit');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1005, 101, 1, 'Performance Tuning');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1006, 101, 1, 'Load Testing');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1007, 101, 1, 'UI Refactoring');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1008, 101, 1, 'Data Migration');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1009, 101, 1, 'Compliance Check');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1010, 101, 1, 'Reporting');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1011, 101, 1, 'Maintenance');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1012, 101, 1, 'Backups');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1013, 101, 1, 'API Documentation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1014, 101, 1, 'Client Sync');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1015, 101, 1, 'Code Review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1016, 101, 1, 'Deploy');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1017, 101, 1, 'Final Review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1018, 101, 1, 'Release Prep');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1019, 101, 1, 'Post-mortem');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1020, 101, 1, 'Team Wrap-up');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1021, 101, 1, 'Archiving');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1022, 101, 1, 'Decommission');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1023, 101, 1, 'Feedback Collection');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1024, 101, 1, 'Customer Demo');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1025, 101, 1, 'Budget Reconciliation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1026, 101, 1, 'Resource Release');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1027, 101, 1, 'Final Approval');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1028, 101, 1, 'Sign-off');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1029, 101, 1, 'Lesson Learned');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1030, 101, 1, 'Next Step Planning');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1031, 101, 1, 'Handover');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1032, 101, 1, 'Client Training');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1033, 101, 1, 'Portal Setup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1034, 101, 1, 'Server Setup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1035, 101, 1, 'Networking');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1036, 101, 1, 'Security hardening');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1037, 101, 1, 'Environment config');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1038, 101, 1, 'Log setup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1039, 101, 1, 'Monitoring agent');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1040, 101, 1, 'Backup policy');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1041, 101, 1, 'Recovery test');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1042, 101, 1, 'Patch management');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1043, 101, 1, 'Access control');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1044, 101, 1, 'Compliance audit');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1045, 101, 1, 'License review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1046, 101, 1, 'Domain registration');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1047, 101, 1, 'SSL setup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1048, 101, 1, 'Email gateway');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1049, 101, 1, 'External integration');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1050, 101, 1, 'Webhook setup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1051, 101, 1, 'Data normalization');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1052, 101, 1, 'Index creation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1053, 101, 1, 'Query optimization');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1054, 101, 1, 'Schema design');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1055, 101, 1, 'Entity analysis');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1056, 101, 1, 'UML drafting');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1057, 101, 1, 'Requirement gathering');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1058, 101, 1, 'Stakeholder meeting');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1059, 101, 1, 'Gap analysis');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1060, 101, 1, 'Feasibility study');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1061, 101, 1, 'Market research');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1062, 101, 1, 'Competitor analysis');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1063, 101, 1, 'Budget planning');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1064, 101, 1, 'Resource planning');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1065, 101, 1, 'Timeline estimation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1066, 101, 1, 'Risk assessment');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1067, 101, 1, 'Milestone definition');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1068, 101, 1, 'Team recruitment');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1069, 101, 1, 'Communication plan');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1070, 101, 1, 'Change management');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1071, 101, 1, 'Conflict resolution');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1072, 101, 1, 'Project charter');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1073, 101, 1, 'Scope validation');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1074, 101, 1, 'Quality assurance');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1075, 101, 1, 'Release planning');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1076, 101, 1, 'Beta testing');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1077, 101, 1, 'User acceptance');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1078, 101, 1, 'Training materials');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1079, 101, 1, 'Support plan');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1080, 101, 1, 'Documentation review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1081, 101, 1, 'Architecture review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1082, 101, 1, 'Design review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1083, 101, 1, 'Unit test review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1084, 101, 1, 'Integration test review');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1085, 101, 1, 'Deployment script audit');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1086, 101, 1, 'Rollback strategy');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1087, 101, 1, 'Disaster recovery');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1088, 101, 1, 'Scalability planning');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1089, 101, 1, 'Performance benchmarking');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1090, 101, 1, 'Security patching');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1091, 101, 1, 'Log analysis');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1092, 101, 1, 'Error tracking');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1093, 101, 1, 'Cache management');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1094, 101, 1, 'Database cleanup');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1095, 101, 1, 'Storage check');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1096, 101, 1, 'Network optimization');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1097, 101, 1, 'Load balancer check');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1098, 101, 1, 'CDN verification');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1099, 101, 1, 'Firewall check');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1100, 101, 1, 'System shutdown');