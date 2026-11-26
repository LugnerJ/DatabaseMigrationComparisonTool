DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(id),
    priority SMALLINT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Research', 'Building D', 800000.00);

INSERT INTO users (username, email) VALUES ('alice_eng', 'alice@company.com');
INSERT INTO users (username, email) VALUES ('bob_mkt', 'bob@company.com');
INSERT INTO users (username, email) VALUES ('charlie_hr', 'charlie@company.com');

INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary) VALUES (1, 1, 'Alice', 'Engineer', 95000);
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary) VALUES (2, 2, 'Bob', 'Marketer', 75000);
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary) VALUES (3, 3, 'Charlie', 'Manager', 80000);

INSERT INTO projects (project_name, status, budget_allocated) VALUES ('Migration Alpha', 'Active', 50000);
INSERT INTO projects (project_name, status, budget_allocated) VALUES ('Campaign Beta', 'Planning', 20000);
INSERT INTO projects (project_name, status, budget_allocated) VALUES ('Infrastructure Update', 'Active', 100000);

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Database Schema Setup', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'User Auth Implementation', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (2, 'Social Media Assets', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (3, 'Server Patching', 1, 1);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN skills TEXT;
ALTER TABLE employee_profiles ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users ADD COLUMN department_head_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certification_status BOOLEAN;
ALTER TABLE users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(10);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN overhead_cost NUMERIC(10,2);
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employee_profiles ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE users ADD COLUMN account_expiry DATE;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN start_time_preference TIME;
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE departments ADD COLUMN lab_space_access BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN travel_allowance NUMERIC(10,2);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20)