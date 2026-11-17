DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS internal_departments;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE internal_departments (
department_id INTEGER PRIMARY KEY,
department_name VARCHAR(255) NOT NULL,
budget_code VARCHAR(50),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
employee_id INTEGER PRIMARY KEY,
full_name VARCHAR(255) NOT NULL,
email VARCHAR(255) UNIQUE NOT NULL,
department_id INTEGER REFERENCES internal_departments(department_id),
hire_date DATE,
salary_grade SMALLINT
);
CREATE TABLE system_projects (
project_id INTEGER PRIMARY KEY,
project_title VARCHAR(255) NOT NULL,
start_date DATE,
deadline DATE,
status_code VARCHAR(20)
);
CREATE TABLE project_tasks (
task_id INTEGER PRIMARY KEY,
project_id INTEGER REFERENCES system_projects(project_id),
task_description TEXT,
assigned_employee INTEGER REFERENCES employee_profiles(employee_id),
priority_level INTEGER
);
CREATE TABLE task_comments (
comment_id INTEGER PRIMARY KEY,
task_id INTEGER REFERENCES project_tasks(task_id),
comment_text TEXT,
author_id INTEGER REFERENCES employee_profiles(employee_id),
created_at TIMESTAMP
);
CREATE TABLE project_assignments (
assignment_id INTEGER PRIMARY KEY,
project_id INTEGER REFERENCES system_projects(project_id),
employee_id INTEGER REFERENCES employee_profiles(employee_id),
role_name VARCHAR(100),
is_active BOOLEAN DEFAULT TRUE
);
INSERT INTO internal_departments VALUES (1, 'Engineering', 'ENG-001', CURRENT_TIMESTAMP);
INSERT INTO internal_departments VALUES (2, 'Operations', 'OPS-001', CURRENT_TIMESTAMP);
INSERT INTO employee_profiles VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-01', 5);
INSERT INTO employee_profiles VALUES (102, 'Bob Jones', 'bob@company.com', 2, '2021-06-15', 4);
INSERT INTO system_projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 'ACTIVE');
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup Database Cluster', 101, 1);
INSERT INTO task_comments VALUES (1, 9001, 'Initiating migration process', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (10, 5001, 101, 'Lead Architect', TRUE);
GRANT SELECT, INSERT, UPDATE, DELETE ON internal_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE internal_departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE;
ALTER TABLE internal_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE system_projects ADD COLUMN budget_allocation DECIMAL(15,2);
ALTER TABLE employee_profiles ADD COLUMN last_review_date DATE;
ALTER TABLE employee_profiles ADD COLUMN middle_initial CHAR(1);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN hours_allocated DECIMAL(10,2);
ALTER TABLE internal_departments ADD COLUMN region_id INTEGER;
ALTER TABLE system_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE internal_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE system_projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE internal_departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;