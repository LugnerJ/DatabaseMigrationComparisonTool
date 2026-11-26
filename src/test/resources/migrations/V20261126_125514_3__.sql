DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    revenue_usd NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(12, 2)
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(20) DEFAULT 'employee',
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    bio TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    assigned_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    estimated_hours INT,
    assigned_to INT REFERENCES system_users(user_id)
);

GRANT SELECT, INSERT, UPDATE ON companies TO app_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON system_users TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO companies (company_id, name, industry, established_date, revenue_usd) VALUES (1, 'Tech Innovations', 'Software', '2010-01-01', 5000000.00);
INSERT INTO company_departments (department_id, company_id, name, location, budget) VALUES (101, 1, 'Development', 'Building A', 1000000.00);
INSERT INTO system_users (user_id, username, email) VALUES (1, 'jdoe', 'john.doe@example.com');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (1, 1, 'John', 'Doe');
INSERT INTO projects (project_id, company_id, name, priority) VALUES (500, 1, 'Migration Project', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1001, 500, 'Design Schema', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1002, 500, 'Implement Migration', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1003, 500, 'Test Connectivity', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1004, 500, 'Validate Indexes', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1005, 500, 'Finalize Documentation', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1006, 500, 'Peer Review', 8);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1007, 500, 'Deployment', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1008, 500, 'Monitoring', 100);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1009, 500, 'Optimization', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1010, 500, 'Security Audit', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1011, 500, 'Backup Check', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1012, 500, 'Recovery Test', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1013, 500, 'User Training', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1014, 500, 'License Audit', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1015, 500, 'Vendor Meeting', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1016, 500, 'Data Cleanse', 50);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1017, 500, 'Performance Tuning', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1018, 500, 'Log Rotation Config', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1019, 500, 'Cache Setup', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1020, 500, 'Load Balancing', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1021, 500, 'CDN Setup', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1022, 500, 'Error Handling', 12);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1023, 500, 'Email Notifications', 8);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1024, 500, 'API Documentation', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1025, 500, 'Frontend Sync', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1026, 500, 'Auth Implementation', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1027, 500, 'Encryption Setup', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1028, 500, 'Firewall Rules', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1029, 500, 'SSO Configuration', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1030, 500, 'Debug Logs', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1031, 500, 'Compliance Check', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1032, 500, 'Unit Testing', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1033, 500, 'Integration Testing', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1034, 500, 'UI Testing', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1035, 500, 'UX Refinement', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1036, 500, 'Prototype Validation', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1037, 500, 'Client Demo', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1038, 500, 'Sprint Retrospective', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1039, 500, 'Backlog Grooming', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1040, 500, 'Roadmap Planning', 6);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1041, 500, 'Capacity Planning', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1042, 500, 'Resource Allocation', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1043, 500, 'Budget Tracking', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1044, 500, 'Stakeholder Update', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1045, 500, 'Risk Assessment', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1046, 500, 'Issue Tracking Setup', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1047, 500, 'Communication Plan', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1048, 500, 'Vendor Selection', 8);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1049, 500, 'Contract Signing', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1050, 500, 'Project Closure', 10)