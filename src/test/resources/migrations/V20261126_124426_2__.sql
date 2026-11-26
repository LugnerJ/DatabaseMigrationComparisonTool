DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    address VARCHAR(200),
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(50)
);
CREATE ROLE manager_role;
CREATE ROLE intern_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON projects TO intern_role;
GRANT SELECT ON project_tasks TO intern_role;
GRANT INSERT ON task_comments TO intern_role;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Building C', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2022-06-10');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5002, 'Security Audit', '2023-02-01', '2023-05-01', 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9001, 5001, 'Database setup', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9002, 5001, 'API integration', 2, 80);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9003, 5002, 'Code scanning', 1, 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 5001, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 5001, 103, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 5002, 101, 'Consultant');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 9001, 'Initial setup complete');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (2, 9002, 'Pending API credentials');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (3, 9003, 'Security scan finished without issues');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN user_id INTEGER;
ALTER TABLE employee_details ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visible BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employee_details ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE departments ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_details ADD COLUMN skype_id VARCHAR(100)