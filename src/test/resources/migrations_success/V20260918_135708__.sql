DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS migration_svc;
CREATE USER migration_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    office_location VARCHAR(100)
);
CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    internal_code VARCHAR(10),
    phone_number VARCHAR(20)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_title VARCHAR(100),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INT,
    performance_rating INT,
    is_full_time BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    project_budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    lead_staff_id INT REFERENCES department_staff(staff_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    assigned_role VARCHAR(50),
    hours_allocated INT,
    start_assignment TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INT REFERENCES users_profiles(user_id),
    priority VARCHAR(20),
    notes TEXT,
    estimated_days INT,
    actual_days INT
);
GRANT SELECT, INSERT, UPDATE ON departments TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON department_staff TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_svc;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preference_theme VARCHAR(20) DEFAULT 'dark';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INT;
INSERT INTO departments (dept_id, dept_name, budget, manager_name, office_location, region_code, cost_center) VALUES (1, 'Engineering', 500000.00, 'Alice Smith', 'Building A', 'US-E', 'CC-100');
INSERT INTO departments (dept_id, dept_name, budget, manager_name, office_location, region_code, cost_center) VALUES (2, 'Marketing', 250000.00, 'Bob Jones', 'Building B', 'US-W', 'CC-200');
INSERT INTO users_profiles (user_id, username, email, account_status, is_admin, phone_number, mfa_enabled, preference_theme) VALUES (101, 'jdoe', 'jdoe@corp.com', 'active', TRUE, '555-0101', TRUE, 'light');
INSERT INTO users_profiles (user_id, username, email, account_status, is_admin, phone_number, mfa_enabled, preference_theme) VALUES (102, 'asmith', 'asmith@corp.com', 'active', FALSE, '555-0102', FALSE, 'dark');
INSERT INTO department_staff (dept_id, user_id, role_title, salary_grade, performance_rating) VALUES (1, 101, 'Senior Dev', 5, 5);
INSERT INTO department_staff (dept_id, user_id, role_title, salary_grade, performance_rating) VALUES (2, 102, 'Coordinator', 3, 4);
INSERT INTO projects (project_name, dept_id, start_date, priority_level, project_budget, lead_staff_id) VALUES ('Alpha migration', 1, '2023-01-01', 1, 100000.00, 1);
INSERT INTO project_tasks (project_id, task_description, deadline, is_completed, assigned_user_id, priority, estimated_days) VALUES (1, 'Database schema design', '2023-12-31', FALSE, 101, 'High', 10);
INSERT INTO project_tasks (project_id, task_description, deadline, is_completed, assigned_user_id, priority, estimated_days) VALUES (1, 'User migration script', '2023-12-31', FALSE, 102, 'Medium', 5);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_staff_dept ON department_staff(dept_id);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_users_email ON users_profiles(email);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE users_profiles ALTER COLUMN account_status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ALTER COLUMN is_admin SET DEFAULT FALSE;
ALTER TABLE department_staff ALTER COLUMN is_full_time SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN start_assignment SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ALTER COLUMN preference_theme SET DEFAULT 'dark';
ALTER TABLE users_profiles ALTER COLUMN mfa_enabled SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN project_budget SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE department_staff ALTER COLUMN performance_rating SET DEFAULT 3;
ALTER TABLE department_staff ALTER COLUMN salary_grade SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN estimated_days SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN actual_days SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;