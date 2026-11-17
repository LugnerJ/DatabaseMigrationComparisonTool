DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS organization_departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE organization_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    staff_id INT PRIMARY KEY,
    dept_id INT REFERENCES organization_departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    staff_id INT REFERENCES department_staff(staff_id),
    bio_text TEXT,
    skills_list TEXT,
    years_experience INT,
    last_updated TIMESTAMP
);

CREATE TABLE system_projects (
    project_id INT PRIMARY KEY,
    project_title VARCHAR(500),
    description_text TEXT,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES system_projects(project_id),
    task_name VARCHAR(255),
    priority_level INT,
    assigned_staff_id INT REFERENCES department_staff(staff_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_content TEXT,
    author_staff_id INT REFERENCES department_staff(staff_id),
    written_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES system_projects(project_id),
    staff_id INT REFERENCES department_staff(staff_id),
    role_description VARCHAR(200),
    assignment_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organization_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON department_staff TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON system_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON organization_departments TO analyst_user;
GRANT SELECT ON department_staff TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON system_projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO organization_departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO organization_departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO organization_departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO organization_departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO organization_departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'Research', 'Building E', 750000.00);

INSERT INTO department_staff (staff_id, dept_id, first_name, last_name, email_address, hire_date) VALUES (101, 1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15');
INSERT INTO department_staff (staff_id, dept_id, first_name, last_name, email_address, hire_date) VALUES (102, 1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22');
INSERT INTO department_staff (staff_id, dept_id, first_name, last_name, email_address, hire_date) VALUES (103, 2, 'Alice', 'Brown', 'a.brown@company.com', '2019-11-02');
INSERT INTO department_staff (staff_id, dept_id, first_name, last_name, email_address, hire_date) VALUES (104, 3, 'Bob', 'Wilson', 'b.wilson@company.com', '2022-05-10');
INSERT INTO department_staff (staff_id, dept_id, first_name, last_name, email_address, hire_date) VALUES (105, 5, 'Charlie', 'Davis', 'c.davis@company.com', '2018-07-30');

INSERT INTO system_projects (project_id, project_title, description_text, start_date, end_date, status_code) VALUES (1, 'Cloud Migration', 'Moving internal systems to cloud infrastructure', '2023-01-01', '2023-12-31', 'ACTIVE');
INSERT INTO system_projects (project_id, project_title, description_text, start_date, end_date, status_code) VALUES (2, 'Web Portal Redesign', 'Updating the external client web portal', '2023-06-01', '2024-06-01', 'PLANNING');
INSERT INTO system_projects (project_id, project_title, description_text, start_date, end_date, status_code) VALUES (3, 'AI Research Initiative', 'Exploring LLM integration in products', '2023-09-01', '2025-09-01', 'RESEARCH');

INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, assigned_staff_id, due_date) VALUES (1, 1, 'Setup VPC', 1, 101, '2023-02-01 09:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, assigned_staff_id, due_date) VALUES (2, 1, 'Data Backup', 2, 102, '2023-02-15 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level, assigned_staff_id, due_date) VALUES (3, 2, 'UI Wireframes', 3, 103, '2023-07-01 12:00:00');

INSERT INTO task_comments (comment_id, task_id, comment_content, author_staff_id, written_at) VALUES (1, 1, 'VPC configuration started.', 101, '2023-01-10 10:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_content, author_staff_id, written_at) VALUES (2, 2, 'Backup scheduled for weekend.', 102, '2023-02-05 14:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_content, author_staff_id, written_at) VALUES (3, 3, 'Design team is working on the theme.', 103, '2023-06-15 11:30:00');

ALTER TABLE organization_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;

UPDATE organization_departments SET is_active = TRUE WHERE department_id > 0;
UPDATE department_staff SET phone_number = '555-0100' WHERE staff_id = 101;
UPDATE system_projects SET priority_score = 10 WHERE project_id = 1;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 1;
UPDATE task_comments SET visibility_level = 2 WHERE comment_id = 1;

CREATE TABLE audit_log_table (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log_table (event_type, target_table) VALUES ('INITIAL_MIGRATION', 'SYSTEM_CORE');
INSERT INTO audit_log_table (event_type, target_table) VALUES ('TABLE_EXPANSION', 'ALL_ENTITIES');
INSERT INTO audit_log_table (event_type, target_table) VALUES ('USER_CREATION', 'ACCESS_CONTROL');
INSERT INTO audit_log_table (event_type, target_table) VALUES ('PERMISSION_GRANT', 'ACCESS_CONTROL');
INSERT INTO audit_log_table (event_type, target_table) VALUES ('DATA_POPULATION', 'ALL_ENTITIES');

SELECT * FROM organization_departments;
SELECT * FROM department_staff;
SELECT * FROM system_projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM audit_log_table;