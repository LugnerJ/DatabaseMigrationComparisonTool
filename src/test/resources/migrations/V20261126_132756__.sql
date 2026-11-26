DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_date TIMESTAMP WITHOUT TIME ZONE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(150),
    budget_allocation NUMERIC(15, 2),
    head_of_department INT REFERENCES users(user_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    department_id INT REFERENCES departments(dept_id),
    employment_start_date DATE NOT NULL,
    job_title VARCHAR(100),
    skills_list TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    lead_manager_id INT REFERENCES users(user_id),
    priority_level INT,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES users(user_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    hours_estimated INT
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO users (username, email_address, password_hash) VALUES ('admin_user', 'admin@corp.com', 'hash_val_1');
INSERT INTO departments (dept_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, priority_level) VALUES ('Cloud Migration', 1);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(5);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN salary_grade INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;

INSERT INTO users (username, email_address, password_hash) VALUES ('dev_user', 'dev@corp.com', 'hash_val_2');
INSERT INTO users (username, email_address, password_hash) VALUES ('hr_user', 'hr@corp.com', 'hash_val_3');
INSERT INTO users (username, email_address, password_hash) VALUES ('support_user', 'support@corp.com', 'hash_val_4');
INSERT INTO departments (dept_name, office_location) VALUES ('HR', 'Building B');
INSERT INTO departments (dept_name, office_location) VALUES ('Support', 'Building C');
INSERT INTO projects (project_name, priority_level) VALUES ('Internal Portal', 2);
INSERT INTO projects (project_name, priority_level) VALUES ('Security Patch', 1);

UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_user';
UPDATE projects SET status_code = 'ACTIVE' WHERE project_name = 'Cloud Migration';
UPDATE projects SET status_code = 'PLANNED' WHERE project_name = 'Internal Portal';
UPDATE departments SET phone_extension = '1001' WHERE dept_name = 'Engineering';

INSERT INTO employee_profiles (user_id, department_id, employment_start_date) VALUES (1, 1, '2020-01-01');
INSERT INTO employee_profiles (user_id, department_id, employment_start_date) VALUES (2, 1, '2021-06-15');
INSERT INTO employee_profiles (user_id, department_id, employment_start_date) VALUES (3, 2, '2019-03-20');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description) VALUES (1, 2, 'Setup base infrastructure');
INSERT INTO project_tasks (project_id, assigned_user_id, task_description) VALUES (2, 3, 'Draft HR policies');

UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_description = 'Setup base infrastructure';
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_description = 'Draft HR policies';

ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE employee_profiles ADD COLUMN office_desk_number VARCHAR(10);

INSERT INTO users (username, email_address, password_hash) VALUES ('backup_user', 'backup@corp.com', 'hash_val_5');
INSERT INTO departments (dept_name, office_location) VALUES ('Logistics', 'Building D');
INSERT INTO projects (project_name, priority_level) VALUES ('Warehouse Automation', 3);

UPDATE users SET preferred_language = 'EN' WHERE username = 'admin_user';
UPDATE departments SET manager_id = 1 WHERE dept_name = 'Engineering';
UPDATE projects SET cost_center_id = 999 WHERE project_name = 'Cloud Migration';

ALTER TABLE employee_profiles ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;