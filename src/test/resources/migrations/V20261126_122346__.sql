DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    allocation_percentage INT,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
INSERT INTO departments (dept_name, location, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget_allocation) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'MKT');
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Core Infrastructure', '2023-01-01', '2023-12-31', 'ACTIVE', 1);
INSERT INTO project_tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (1, 'Database Migration', 1, '2023-06-01', 40);
INSERT INTO project_tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (1, 'Load Testing', 2, '2023-07-15', 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Dependencies updated');
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_level INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON employees, departments, projects, project_tasks TO analyst_user;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN vaccination_status BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited_by_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN note VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN assigned_by_id INT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
GRANT USAGE ON SCHEMA public TO analyst_user;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO company_staff;
ALTER TABLE projects RENAME TO client_projects;
ALTER TABLE project_tasks RENAME TO task_list;
ALTER TABLE task_comments RENAME TO task_feedback;
ALTER TABLE project_assignments RENAME TO assignment_records;
ALTER TABLE company_staff ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE company_departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE client_projects ALTER COLUMN is_confidential SET DEFAULT FALSE;
ALTER TABLE task_list ALTER COLUMN is_blocked SET DEFAULT FALSE;
ALTER TABLE task_feedback ALTER COLUMN is_pinned SET DEFAULT FALSE;
ALTER TABLE assignment_records ALTER COLUMN approval_status SET DEFAULT 'PENDING'