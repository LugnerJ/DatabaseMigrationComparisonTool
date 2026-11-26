DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    status_level INTEGER DEFAULT 1,
    preferences VARCHAR(500),
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);

INSERT INTO projects (title, description, budget_allocated, project_status, priority_level) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 100000.00, 'In Progress', 1);
INSERT INTO projects (title, description, budget_allocated, project_status, priority_level) VALUES ('Q3 Campaign', 'Quarterly marketing launch', 50000.00, 'Planning', 2);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Campaign Manager');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Initial Assessment', 1, '2024-12-01', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'VPC Setup', 1, '2024-12-15', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Draft Content', 2, '2024-11-20', 15);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN full_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_rank VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE projects SET project_status = 'Completed' WHERE project_id = 1;
UPDATE user_profiles SET full_name = 'Alice Smith' WHERE username = 'alice_eng';
UPDATE user_profiles SET full_name = 'Bob Jones' WHERE username = 'bob_mkt';
UPDATE departments SET location = 'New York', manager_name = 'John Doe' WHERE department_id = 1;
UPDATE project_tasks SET priority_rank = 'High' WHERE task_id = 1;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank) VALUES (2, 'Design Graphics', 2, '2024-11-25', 30, 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank) VALUES (1, 'Security Review', 1, '2024-12-20', 10, 'Critical');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank) VALUES (1, 'Data Migration', 1, '2024-12-30', 80, 'High');

ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN account_expiry DATE;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);

UPDATE projects SET audit_trail_id = 'AT-001' WHERE project_id = 1;
UPDATE user_profiles SET internal_id = 'INT-999' WHERE username = 'alice_eng';
UPDATE departments SET cost_center_code = 'CC-101' WHERE department_id = 1;
UPDATE project_tasks SET sprint_name = 'Sprint 1' WHERE task_id = 1;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name) VALUES (2, 'Social Media Post', 2, '2024-11-28', 5, 'Low', 'Sprint 2');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name) VALUES (2, 'Final Review', 2, '2024-12-05', 10, 'Medium', 'Sprint 2');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name) VALUES (1, 'Testing', 1, '2025-01-05', 40, 'High', 'Sprint 3');

ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN log_file_path VARCHAR(255);

UPDATE projects SET visibility_setting = 'public' WHERE project_id = 2;
UPDATE user_profiles SET office_building = 'Building A' WHERE username = 'alice_eng';
UPDATE departments SET fiscal_year_start = '2024-01-01' WHERE department_id = 1;
UPDATE project_members SET work_type = 'Contractor' WHERE member_id = 1;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name, error_count) VALUES (1, 'Final Cleanup', 1, '2025-01-10', 5, 'Low', 'Sprint 3', 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name, error_count) VALUES (2, 'Press Release', 2, '2024-12-07', 8, 'Medium', 'Sprint 2', 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name, error_count) VALUES (1, 'Documentation Upload', 1, '2025-01-12', 2, 'Low', 'Sprint 3', 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name, error_count) VALUES (2, 'Post-Mortem', 2, '2024-12-10', 4, 'Medium', 'Sprint 2', 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_rank, sprint_name, error_count) VALUES (1, 'Final Approval', 1, '2025-01-15', 1, 'Critical', 'Sprint 3', 0)