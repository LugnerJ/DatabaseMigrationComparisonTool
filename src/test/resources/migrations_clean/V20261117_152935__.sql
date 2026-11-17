DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS project_categories;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP WITHOUT TIME ZONE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    employee_grade INTEGER,
    salary_band VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES project_categories(category_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    tags VARCHAR(255),
    audit_log TEXT,
    severity_rank INTEGER
);

ALTER TABLE project_categories ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN updated_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_categories ADD COLUMN version_number INTEGER DEFAULT 1;

ALTER TABLE application_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE application_users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE application_users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE application_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;

ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferences_json TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN is_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(1024);

GRANT SELECT ON project_categories TO analyst_role;
GRANT SELECT ON application_users TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO analyst_role;

GRANT ALL PRIVILEGES ON project_categories TO manager_role;
GRANT ALL PRIVILEGES ON application_users TO manager_role;
GRANT ALL PRIVILEGES ON user_profiles TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;

GRANT analyst_role TO app_user_admin;

INSERT INTO project_categories (category_name, priority_level) VALUES ('Development', 1);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Maintenance', 2);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Research', 3);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Support', 4);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Documentation', 5);

INSERT INTO application_users (username, email) VALUES ('admin_root', 'admin@enterprise.com');
INSERT INTO application_users (username, email) VALUES ('dev_lead', 'dev@enterprise.com');
INSERT INTO application_users (username, email) VALUES ('qa_tester', 'qa@enterprise.com');

INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (2, 'John', 'Developer', 'Engineering');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (3, 'Jane', 'Tester', 'QA');

INSERT INTO project_tasks (category_id, task_name, estimated_hours) VALUES (1, 'Initialize Database', 10.5);
INSERT INTO project_tasks (category_id, task_name, estimated_hours) VALUES (2, 'Cleanup Logs', 2.0);
INSERT INTO project_tasks (category_id, task_name, estimated_hours) VALUES (3, 'Research New Frameworks', 40.0);
INSERT INTO project_tasks (category_id, task_name, estimated_hours) VALUES (4, 'Fix User Bug', 5.5);
INSERT INTO project_tasks (category_id, task_name, estimated_hours) VALUES (5, 'Update Wiki', 8.0);

UPDATE project_tasks SET completion_percentage = 100 WHERE task_id = 1;
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 2;
UPDATE project_tasks SET completion_percentage = 10 WHERE task_id = 3;
UPDATE project_tasks SET completion_percentage = 0 WHERE task_id = 4;
UPDATE project_tasks SET completion_percentage = 20 WHERE task_id = 5;

ALTER TABLE project_categories ALTER COLUMN category_name SET NOT NULL;
ALTER TABLE application_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;