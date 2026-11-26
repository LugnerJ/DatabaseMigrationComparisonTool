DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade SMALLINT,
    home_address VARCHAR(500),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id),
    budget_code VARCHAR(50),
    location_code VARCHAR(20),
    office_room VARCHAR(20),
    is_operational BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level SMALLINT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10,2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;
INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@corp.local');
INSERT INTO company_departments (dept_name, budget_code) VALUES ('Engineering', 'ENG-001');
INSERT INTO company_departments (dept_name, budget_code) VALUES ('HR', 'HR-001');
INSERT INTO company_departments (dept_name, budget_code) VALUES ('Finance', 'FIN-001');
INSERT INTO company_departments (dept_name, budget_code) VALUES ('Marketing', 'MKT-001');
INSERT INTO projects (project_name, dept_id, start_date) VALUES ('Cloud Migration', 1, '2023-01-01');
INSERT INTO projects (project_name, dept_id, start_date) VALUES ('Annual Audit', 3, '2023-05-01');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup VPC', 40.50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configure IAM', 20.00);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started infrastructure provisioning');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Waiting for network approval');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Reviewing documentation');
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN total_staff_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
INSERT INTO system_users (username, email, middle_name) VALUES ('jdoe', 'jdoe@corp.local', 'Alexander');
INSERT INTO system_users (username, email, middle_name) VALUES ('asmith', 'asmith@corp.local', 'Maria');
INSERT INTO system_users (username, email, middle_name) VALUES ('bwayne', 'bwayne@corp.local', 'Thomas');
INSERT INTO employee_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO employee_profiles (user_id, first_name, last_name) VALUES (3, 'Alice', 'Smith');
INSERT INTO employee_profiles (user_id, first_name, last_name) VALUES (4, 'Bruce', 'Wayne');
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET risk_score = 5 WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 4, 'Financial Analyst');