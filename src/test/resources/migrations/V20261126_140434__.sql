DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    created_by INT REFERENCES user_profiles(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES user_profiles(user_id),
    task_name VARCHAR(255),
    priority INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE user_profiles TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in_progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Beta', 75000.00, 'planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Gamma', 120000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Delta', 25000.00, 'on_hold');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Migration Scripting', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Infrastructure Audit', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Security Compliance Review', 1);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
INSERT INTO user_profiles (username, email) VALUES ('dev_user_01', 'dev01@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_user_02', 'dev02@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_user_03', 'dev03@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_user_04', 'dev04@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_user_05', 'dev05@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('qa_user_01', 'qa01@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('qa_user_02', 'qa02@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('qa_user_03', 'qa03@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('qa_user_04', 'qa04@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('qa_user_05', 'qa05@corp.com');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Cleanup Old Tables', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Verify Index Integrity', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Performance Tuning', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Load Testing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Backup Verification', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final UAT Sign-off', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'System Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Network Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Firewall Policy Review', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Documentation Update', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'User Training Session', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Support Ticket Handover', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Final Report Generation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Cache Strategy Analysis', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Log Aggregation Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Monitoring Tool Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sanity Test Execution', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Environment Variable Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Cluster Health Check', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Post-Migration cleanup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Client Feedback Loop', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Vendor Coordination', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Patch Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Consistency Audit', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Storage Allocation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Batch Processing Job', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Capacity Planning', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Frontend Asset Bundling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Backend Service Scaling', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Database Sharding Plan', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Disaster Recovery Drill', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Translation Service Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Error Log Analysis', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Latency Optimization', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'External Service Sync', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'OAuth Integration', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'IAM Policy Refinement', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Load Balancer Tweaks', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'CDN Purge Automation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CSS Minification', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Image Optimization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Session Management', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Cookie Policy Check', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Testing Suite', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Integration Testing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'End-to-End Testing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Manual Verification', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Build Pipeline Fixes', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Container Registry Update', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Kubernetes Manifest Review', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Git Branch Cleanup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Readme Documentation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Changelog Publication', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Version Tagging', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Archival Procedure', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Manual Creation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'API Reference Update', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'SDK Distribution', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Third-party License Audit', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Billing Dashboard Fix', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Tax Rate Update', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Audit Trail Verification', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Regulatory Compliance Export', 1);