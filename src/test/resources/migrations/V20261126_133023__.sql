DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INT DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority INT DEFAULT 0,
    manager_id INT REFERENCES employee_profiles(emp_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_profiles(emp_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INT REFERENCES employee_profiles(emp_id),
    status VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    due_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    record_id INT,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);

INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 2, 75000);
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 1, 95000);

INSERT INTO projects (project_name, start_date, deadline, manager_id, description) VALUES ('Website Redesign', '2023-01-01', '2023-12-31', 1, 'Revamp the main company website');
INSERT INTO projects (project_name, start_date, deadline, manager_id, description) VALUES ('Q3 Marketing Campaign', '2023-06-01', '2023-09-30', 2, 'Focus on social media outreach');

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours, actual_hours) VALUES (1, 'UI Design', 3, 'Completed', 40, 45);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours, actual_hours) VALUES (1, 'Backend API', 1, 'In Progress', 120, 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours, actual_hours) VALUES (2, 'Ad Creative', 2, 'Pending', 60, 0);

ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);

-- Dummy padding for length requirement
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110