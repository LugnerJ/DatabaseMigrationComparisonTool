DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS mgr_user_01;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department VARCHAR(100),
    priority_level INT,
    is_public BOOLEAN DEFAULT FALSE,
    created_by INT
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    description TEXT,
    documentation_url VARCHAR(500),
    technical_stack TEXT,
    milestones TEXT,
    risk_assessment TEXT,
    compliance_tags TEXT,
    UNIQUE(project_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assignee_id INT,
    status VARCHAR(50) DEFAULT 'pending',
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    dependency_task_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE developer_role;
CREATE ROLE project_manager;

CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER mgr_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT developer_role TO dev_user_01;
GRANT project_manager TO mgr_user_01;

GRANT SELECT, INSERT, UPDATE ON user_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

INSERT INTO user_profiles (username, email, full_name) VALUES ('admin_dev', 'dev1@company.com', 'Developer One');
INSERT INTO user_profiles (username, email, full_name) VALUES ('admin_mgr', 'mgr1@company.com', 'Manager One');

INSERT INTO projects (project_name, budget, start_date, priority_level) VALUES ('Alpha System', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, priority_level) VALUES ('Beta Platform', 75000.00, '2023-02-01', 2);
INSERT INTO projects (project_name, budget, start_date, priority_level) VALUES ('Gamma Services', 120000.00, '2023-03-01', 1);

INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Schema Design', 'completed', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Integration', 'in_progress', 40);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Frontend Mockups', 'pending', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (3, 'Security Audit', 'pending', 50);

INSERT INTO project_details (project_id, description, technical_stack) VALUES (1, 'Initial core infrastructure project', 'PostgreSQL, Node.js');
INSERT INTO project_details (project_id, description, technical_stack) VALUES (2, 'Customer facing platform', 'React, TypeScript');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 1, 'Support Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (3, 2, 'Project Lead');

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20) DEFAULT 'internal';
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN global_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN internal_memo TEXT;
ALTER TABLE projects ADD COLUMN support_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_reqs TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deployment_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN original_estimate INT;
ALTER TABLE project_tasks ADD COLUMN variance_hours INT;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN department_id INT;
ALTER TABLE user_profiles ADD COLUMN manager_id INT;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN location_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN employee_grade INT;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE project_details ADD COLUMN architecture_diagram TEXT;
ALTER TABLE project_details ADD COLUMN deployment_pipeline TEXT;
ALTER TABLE project_details ADD COLUMN staging_url VARCHAR(500);
ALTER TABLE project_details ADD COLUMN prod_url VARCHAR(500);
ALTER TABLE project_details ADD COLUMN db_schema_version VARCHAR(20);
ALTER TABLE project_details ADD COLUMN cache_strategy VARCHAR(50);
ALTER TABLE project_details ADD COLUMN monitoring_endpoint VARCHAR(255);
ALTER TABLE project_details ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE project_details ADD COLUMN error_threshold INT;
ALTER TABLE project_details ADD COLUMN data_retention_days INT;
ALTER TABLE project_members ADD COLUMN availability_percent INT DEFAULT 100;
ALTER TABLE project_members ADD COLUMN daily_allocation_hours INT;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN internal_rating INT;
ALTER TABLE project_members ADD COLUMN assigned_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN exit_reason TEXT;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_rank;
ALTER TABLE project_tasks RENAME COLUMN status TO workflow_state;
ALTER TABLE user_profiles RENAME COLUMN full_name TO display_name;
ALTER TABLE project_details RENAME COLUMN documentation_url TO docs_reference;
ALTER TABLE project_members RENAME COLUMN role_assigned TO designation;