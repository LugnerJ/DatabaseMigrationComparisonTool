DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users_system(user_id)
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL UNIQUE REFERENCES projects(project_id),
    description TEXT,
    location VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users_system(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INT,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users_system TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, start_date, budget, manager_id) 
VALUES ('Alpha Project', '2023-01-01', 50000.00, 1);
INSERT INTO project_details (project_id, description, location) 
VALUES (1, 'Initial phase setup', 'Building A');
INSERT INTO project_tasks (project_id, task_title, status, priority) 
VALUES (1, 'Define Requirements', 'Done', 1);

INSERT INTO users_system (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority) 
VALUES (1, 2, 'Implement Backend', 'In Progress', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority) 
VALUES (1, 2, 'Design API', 'Pending', 3);

INSERT INTO users_system (username, email) VALUES ('qa_one', 'qa1@corp.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'QA');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority) 
VALUES (1, 3, 'Run Unit Tests', 'Pending', 1);

INSERT INTO users_system (username, email) VALUES ('ops_one', 'ops1@corp.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'DevOps');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority) 
VALUES (1, 4, 'Configure CI/CD', 'Pending', 2);

INSERT INTO projects (project_name, start_date, budget, manager_id) 
VALUES ('Beta Project', '2024-01-01', 75000.00, 1);
INSERT INTO project_details (project_id, description, location) 
VALUES (2, 'Secondary expansion', 'Building B');

INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority) 
VALUES (2, 2, 'Research Market', 'Pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority) 
VALUES (2, 3, 'Draft Report', 'Pending', 2);

ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 5;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 6;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 7;

INSERT INTO users_system (username, email) VALUES ('guest_user', 'guest@corp.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'Guest');

ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN department VARCHAR(100) DEFAULT 'General';

UPDATE users_system SET department = 'Management' WHERE user_id = 1;
UPDATE users_system SET department = 'Engineering' WHERE user_id = 2;
UPDATE users_system SET department = 'Quality Assurance' WHERE user_id = 3;
UPDATE users_system SET department = 'Operations' WHERE user_id = 4;
UPDATE users_system SET department = 'Marketing' WHERE user_id = 5;

ALTER TABLE project_details ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);

UPDATE project_tasks SET tags = 'Documentation, Architecture' WHERE task_id = 1;
UPDATE project_tasks SET tags = 'Core, Backend' WHERE task_id = 2;
UPDATE project_tasks SET tags = 'Rest, Swagger' WHERE task_id = 3;
UPDATE project_tasks SET tags = 'QA, Automation' WHERE task_id = 4;
UPDATE project_tasks SET tags = 'DevOps, Docker' WHERE task_id = 5;
UPDATE project_tasks SET tags = 'Research' WHERE task_id = 6;
UPDATE project_tasks SET tags = 'Report, Analytics' WHERE task_id = 7;

ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'Internal';
UPDATE projects SET category = 'Client Facing' WHERE project_id = 2;

ALTER TABLE projects ADD COLUMN phase VARCHAR(50) DEFAULT 'Planning';
UPDATE projects SET phase = 'Completed' WHERE project_id = 1;
UPDATE projects SET phase = 'Active' WHERE project_id = 2;

INSERT INTO project_tasks (project_id, assigned_to, task_title, status, priority, estimated_hours, tags) 
VALUES (2, 4, 'Deployment Preparation', 'Pending', 1, 5, 'Deployment');

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE project_members SET is_lead = TRUE WHERE user_id = 1;
UPDATE project_members SET is_lead = FALSE WHERE user_id > 1;

ALTER TABLE project_details ADD COLUMN documentation_url VARCHAR(500);

UPDATE project_details SET documentation_url = 'https://docs.alpha.corp' WHERE project_id = 1;
UPDATE project_details SET documentation_url = 'https://docs.beta.corp' WHERE project_id = 2;

ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);

UPDATE users_system SET office_location = 'New York' WHERE user_id = 1;
UPDATE users_system SET office_location = 'San Francisco' WHERE user_id = 2;
UPDATE users_system SET office_location = 'London' WHERE user_id = 3;
UPDATE users_system SET office_location = 'Berlin' WHERE user_id = 4;
UPDATE users_system SET office_location = 'Tokyo' WHERE user_id = 5;

ALTER TABLE project_tasks ADD COLUMN comments TEXT;

UPDATE project_tasks SET comments = 'Prioritize based on feedback' WHERE task_id = 1;
UPDATE project_tasks SET comments = 'Use microservice approach' WHERE task_id = 2;

ALTER TABLE project_tasks ADD COLUMN dependency_id INT;

UPDATE project_tasks SET dependency_id = 1 WHERE task_id = 2;
UPDATE project_tasks SET dependency_id = 2 WHERE task_id = 3;

ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;

UPDATE project_members SET hourly_rate = 150.00 WHERE user_id = 2;
UPDATE project_members SET hourly_rate = 120.00 WHERE user_id = 3;
UPDATE project_members SET hourly_rate = 130.00 WHERE user_id = 4;
UPDATE project_members SET hourly_rate = 80.00 WHERE user_id = 5;

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_details ADD COLUMN internal_code VARCHAR(20);

UPDATE project_details SET internal_code = 'ALPH-001' WHERE project_id = 1;
UPDATE project_details SET internal_code = 'BETA-001' WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_milestone = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_milestone = TRUE WHERE task_id = 6;

ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

UPDATE users_system SET preferred_language = 'en' WHERE user_id < 5;
UPDATE users_system SET preferred_language = 'ja' WHERE user_id = 5;

ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';

UPDATE projects SET currency = 'EUR' WHERE project_id = 1;
UPDATE projects SET currency = 'USD' WHERE project_id = 2;

ALTER TABLE project_members ADD COLUMN notes_member TEXT;

UPDATE project_members SET notes_member = 'Senior Staff' WHERE user_id = 2;
UPDATE project_members SET notes_member = 'Contractor' WHERE user_id = 3;

ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;

UPDATE project_tasks SET resolution_date = CURRENT_TIMESTAMP WHERE status = 'Done';

ALTER TABLE project_details ADD COLUMN contact_person VARCHAR(100);

UPDATE project_details SET contact_person = 'John Doe' WHERE project_id = 1;
UPDATE project_details SET contact_person = 'Jane Smith' WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10) DEFAULT '1.0';

UPDATE project_tasks SET version_number = '1.1' WHERE task_id < 5;
UPDATE project_tasks SET version_number = '1.0' WHERE task_id >= 5;

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';

UPDATE projects SET priority_level = 'High' WHERE project_id = 1;
UPDATE projects SET priority_level = 'Low' WHERE project_id = 2;

ALTER TABLE project_members ADD COLUMN clearance_level INT DEFAULT 1;

UPDATE project_members SET clearance_level = 5 WHERE user_id = 1;
UPDATE project_members SET clearance_level = 3 WHERE user_id = 2;
UPDATE project_members SET clearance_level = 2 WHERE user_id = 3;
UPDATE project_members SET clearance_level = 4 WHERE user_id = 4;
UPDATE project_members SET clearance_level = 1 WHERE user_id = 5;

ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;

UPDATE project_tasks SET audit_trail = 'Created via script' WHERE task_id > 0;

ALTER TABLE project_tasks ADD COLUMN quality_score INT DEFAULT 0;

UPDATE project_tasks SET quality_score = 95 WHERE task_id = 1;
UPDATE project_tasks SET quality_score = 88 WHERE task_id = 2;
UPDATE project_tasks SET quality_score = 92 WHERE task_id = 3;
UPDATE project_tasks SET quality_score = 85 WHERE task_id = 4;
UPDATE project_tasks SET quality_score = 90 WHERE task_id = 5;
UPDATE project_tasks SET quality_score = 80 WHERE task_id = 6;
UPDATE project_tasks SET quality_score = 87 WHERE task_id = 7;
UPDATE project_tasks SET quality_score = 0 WHERE task_id = 8;

ALTER TABLE users_system ADD COLUMN last_ip_address VARCHAR(45);
UPDATE users_system SET last_ip_address = '127.0.0.1' WHERE user_id = 1;

ALTER TABLE projects ADD COLUMN risk_factor INT DEFAULT 0;
UPDATE projects SET risk_factor = 10 WHERE project_id = 1;
UPDATE projects SET risk_factor = 25 WHERE project_id = 2;

ALTER TABLE project_details ADD COLUMN parent_project_id INT;

UPDATE project_details SET parent_project_id = 1 WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
UPDATE project_tasks SET task_category = 'Development' WHERE task_id < 6;
UPDATE project_tasks SET task_category = 'Research' WHERE task_id >= 6;

ALTER TABLE users_system ADD COLUMN skype_handle VARCHAR(100);

ALTER TABLE project_members ADD COLUMN report_to INT;
UPDATE project_members SET report_to = 1 WHERE user_id > 1;

ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
UPDATE project_tasks SET reviewer_id = 1 WHERE task_id > 0;

ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET feedback_required = TRUE WHERE quality_score < 90;

ALTER TABLE project_details ADD COLUMN last_audit_date DATE;
UPDATE project_details SET last_audit_date = CURRENT_DATE WHERE detail_id > 0;

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET is_billable = FALSE WHERE task_category = 'Research';

ALTER TABLE project_tasks ADD COLUMN time_spent_total INT DEFAULT 0;
UPDATE project_tasks SET time_spent_total = 10 WHERE task_id = 1;

ALTER TABLE project_members ADD COLUMN vacation_days_left INT DEFAULT 20;

ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(10);
UPDATE project_tasks SET flag_color = 'Red' WHERE priority = 1;
UPDATE project_tasks SET flag_color = 'Yellow' WHERE priority = 2;
UPDATE project_tasks SET flag_color = 'Green' WHERE priority = 3;

ALTER TABLE project_tasks ADD COLUMN is_active_task BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN complexity_level INT DEFAULT 1;

UPDATE project_tasks SET complexity_level = 5 WHERE estimated_hours > 30;
UPDATE project_tasks SET complexity_level = 3 WHERE estimated_hours BETWEEN 15 AND 30;
UPDATE project_tasks SET complexity_level = 1 WHERE estimated_hours < 15;

ALTER TABLE project_tasks ADD COLUMN custom_metadata_key VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_metadata_val VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'Private';

ALTER TABLE project_tasks ADD COLUMN original_deadline TIMESTAMP;
UPDATE project_tasks SET original_deadline = deadline;

ALTER TABLE project_tasks ADD COLUMN last_comment_id INT;

ALTER TABLE project_tasks ADD COLUMN task_owner_department VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN is_frozen BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN task_uuid VARCHAR(36);

ALTER TABLE project_tasks ADD COLUMN lock_version INT DEFAULT 0;

ALTER TABLE project_tasks ADD COLUMN created_by_user_id INT;
UPDATE project_tasks SET created_by_user_id = 1;

ALTER TABLE project_tasks ADD COLUMN last_modified_by_user_id INT;
UPDATE project_tasks SET last_modified_by_user_id = 1;

ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'Email';

ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;

ALTER TABLE project_tasks ADD COLUMN display_order INT DEFAULT 100;

ALTER TABLE project_tasks ADD COLUMN auto_close BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN work_log_json_data VARCHAR(1000);

ALTER TABLE project_tasks ADD COLUMN primary_resource_id INT;

ALTER TABLE project_tasks ADD COLUMN secondary_resource_id INT;

ALTER TABLE project_tasks ADD COLUMN capacity_percentage INT DEFAULT 100;

ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN template_id INT;

ALTER TABLE project_tasks ADD COLUMN project_area VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INT DEFAULT 1;

ALTER TABLE project_tasks ADD COLUMN priority_multiplier NUMERIC(3, 2) DEFAULT 1.00;

ALTER TABLE project_tasks ADD COLUMN alert_triggered BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN alert_message VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN deleted_by INT;

ALTER TABLE project_tasks ADD COLUMN deletion_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN recovery_code VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20) DEFAULT 'Synced';

ALTER TABLE project_tasks ADD COLUMN sync_timestamp TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN last_sync_result VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN feature_flag_list VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN security_classification VARCHAR(20) DEFAULT 'Standard';

ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN emergency_contact VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN reviewer_comments TEXT;

ALTER TABLE project_tasks ADD COLUMN final_approval_status VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN final_approver_id INT;

ALTER TABLE project_tasks ADD COLUMN completion_percentage INT DEFAULT 0;

UPDATE project_tasks SET completion_percentage = 100 WHERE status = 'Done';
UPDATE project_tasks SET completion_percentage = 50 WHERE status = 'In Progress';
UPDATE project_tasks SET completion_percentage = 0 WHERE status = 'Pending'