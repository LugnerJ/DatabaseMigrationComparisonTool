DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code CHAR(5) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    project_lead_id INT REFERENCES employee_profiles(emp_id),
    status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(dept_id)
);

CREATE TABLE team_members (
    membership_id SERIAL PRIMARY KEY,
    team_id INT REFERENCES project_teams(team_id),
    employee_id INT REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(100),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES employee_profiles(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employee_profiles(emp_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_profiles(emp_id),
    allocation_percentage INT DEFAULT 100,
    assignment_start DATE,
    assignment_end DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG01');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT01');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS01');
INSERT INTO departments (dept_name, dept_code) VALUES ('Product', 'PRD01');

INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 500000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Marketing Campaign', 200000.00, 'PLANNING');

INSERT INTO project_tasks (project_id, task_title, description, priority) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 5);
INSERT INTO project_tasks (project_id, task_title, description, priority) VALUES (1, 'Database Schema', 'Design migration schema', 4);

INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('employee_profiles', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_tasks', 'INSERT', 'admin_user');

ALTER TABLE employee_profiles ADD COLUMN internal_phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;