DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_audit_logs;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    actor_name VARCHAR(100),
    affected_table VARCHAR(100),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT ON user_audit_logs TO app_user_manager;

GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (5, 'Finance', 'Building A', 400000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2019-03-22', 92000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (3, 'Alice', 'Brown', 'abrown@corp.com', '2021-06-10', 75000, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (4, 'Bob', 'White', 'bwhite@corp.com', '2018-11-05', 68000, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (5, 'Charlie', 'Green', 'cgreen@corp.com', '2022-02-12', 72000, 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (102, 'Brand Refresh', '2023-02-01', '2023-08-01', 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (103, 'Recruitment Drive', '2023-03-01', '2023-06-01', 'In Progress', 3);

INSERT INTO project_members (member_id, project_id, employee_id, role_title, joined_at) VALUES (1, 101, 1, 'Lead Architect', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, employee_id, role_title, joined_at) VALUES (2, 101, 2, 'DevOps Engineer', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, employee_id, role_title, joined_at) VALUES (3, 102, 3, 'Creative Director', CURRENT_TIMESTAMP);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (1001, 101, 'Set up staging environment', 1, '2023-02-15 17:00:00+00', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (1002, 101, 'Migrate databases', 2, '2023-03-01 17:00:00+00', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (1003, 102, 'Design new logos', 1, '2023-04-01 17:00:00+00', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE user_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE departments RENAME COLUMN office_location TO physical_address;
ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_tasks RENAME COLUMN task_description TO task_summary;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE user_audit_logs ADD COLUMN raw_data TEXT;
ALTER TABLE user_audit_logs ADD COLUMN query_text TEXT;
ALTER TABLE user_audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN legacy_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN legacy_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_percentage INT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);