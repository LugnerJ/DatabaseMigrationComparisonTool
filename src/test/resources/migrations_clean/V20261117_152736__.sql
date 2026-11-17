DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description VARCHAR(2000),
    department_code VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    task_details VARCHAR(4000),
    assigned_to INTEGER REFERENCES users_system(user_id),
    status_code VARCHAR(20),
    due_date TIMESTAMP
);
INSERT INTO users_system (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, owner_id, budget, department_code) VALUES ('Global Infra', 1, 500000.00, 'IT-01');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Server Setup', 'Install OS on all nodes', 'IN_PROGRESS');
GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS location_city VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_index INTEGER;
INSERT INTO users_system (username, email, profile_data) VALUES ('dev_one', 'dev1@example.com', 'Primary Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Dev');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Data Migration', 'Clean up legacy logs', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Firewall Config', 'Update ACLs', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Backup Routine', 'Establish cron jobs', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Monitor Setup', 'Enable SNMP traps', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'User Audit', 'Audit security groups', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Docs Update', 'Write admin manual', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Patching', 'Apply kernel updates', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Provisioning', 'Automate VM deployments', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Scaling', 'Load balancer adjustment', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Network Test', 'Verify latency requirements', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Security Review', 'Third party audit', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Cert Renewal', 'Update SSL certificates', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Disk Cleanup', 'Remove temp files', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Cache Flush', 'Clear redis nodes', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Log Rotation', 'Configure logrotate', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'IAM Role Policy', 'Standardize roles', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'DNS Update', 'Propagate records', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'DB Indexing', 'Optimize table reads', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Capacity Planning', 'Forecast hardware usage', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Power Fail Test', 'UPS battery simulation', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Cooling Check', 'Temp sensor calibration', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Cable Management', 'Route fiber patch panels', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Switch VLANs', 'Update port assignments', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'WAF Update', 'Refresh rule set', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Endpoint Scan', 'Run antivirus check', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'SIEM Integration', 'Push logs to collector', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Data Archiving', 'Cold storage migration', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Capacity Review', 'Meet with stakeholders', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, task_details, status_code) VALUES (1, 'Final Cleanup', 'Remove debris from server room', 'PENDING');
UPDATE users_system SET profile_data = 'Senior Admin' WHERE username = 'admin_user';
UPDATE projects SET budget = 600000.00 WHERE project_name = 'Global Infra';
UPDATE project_tasks SET status_code = 'COMPLETED' WHERE task_title = 'Server Setup';
UPDATE project_tasks SET status_code = 'IN_PROGRESS' WHERE task_title = 'Data Migration';