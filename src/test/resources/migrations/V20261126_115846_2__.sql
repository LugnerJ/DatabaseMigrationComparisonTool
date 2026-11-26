DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    job_title VARCHAR(100),
    salary_grade INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INT,
    status_code VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    commenter_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE employee_profiles ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_level INT;

INSERT INTO departments (dept_name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Finance', 300000.00, 103);
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Human Resources', 150000.00, 104);
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Operations', 400000.00, 105);

INSERT INTO users (username, email_address) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email_address) VALUES ('manager', 'manager@corp.com');
INSERT INTO users (username, email_address) VALUES ('developer1', 'dev1@corp.com');
INSERT INTO users (username, email_address) VALUES ('analyst', 'analyst@corp.com');
INSERT INTO users (username, email_address) VALUES ('hr_rep', 'hr@corp.com');

INSERT INTO projects (project_name, internal_code, priority_level) VALUES ('Migration Alpha', 'MIG-001', 1);
INSERT INTO projects (project_name, internal_code, priority_level) VALUES ('Database Overhaul', 'DB-999', 2);
INSERT INTO projects (project_name, internal_code, priority_level) VALUES ('Cloud Shift', 'CLD-202', 3);

INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (1, 'Initial Schema setup', 1);
INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (1, 'Migrate existing data', 2);
INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (2, 'Optimize query execution', 1);
INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (2, 'Backup validation', 2);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Alpha Release', '2024-12-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Performance Review', '2024-11-15');

INSERT INTO employee_profiles (user_id, dept_id, job_title) VALUES (1, 1, 'CTO');
INSERT INTO employee_profiles (user_id, dept_id, job_title) VALUES (2, 1, 'Project Manager');
INSERT INTO employee_profiles (user_id, dept_id, job_title) VALUES (3, 1, 'Senior Developer');
INSERT INTO employee_profiles (user_id, dept_id, job_title) VALUES (4, 3, 'Data Analyst');
INSERT INTO employee_profiles (user_id, dept_id, job_title) VALUES (5, 4, 'HR Specialist');

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Starting the process');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 3, 'Found some issues with indexing');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Manager');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Backend Engineer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 4, 'Data Integrity Specialist');

COMMIT;