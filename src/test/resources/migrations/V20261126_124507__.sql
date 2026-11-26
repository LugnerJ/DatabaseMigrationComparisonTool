DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT,
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT,
    status VARCHAR(50),
    priority INT,
    budget_allocated INT,
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_to INT,
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    comment_text TEXT,
    author_id INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (author_id) REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    emp_id INT,
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT, UPDATE ON project_tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Design', 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (500, 'Cloud Migration', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (1001, 500, 'Configure Network', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Task started', 102);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2001, 500, 102, 'Lead Backend Engineer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INT;
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name, floor_number) VALUES (3, 'HR', 'Building C', 50000, 'Carol', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, middle_name, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 'Francis', '555-0101');
INSERT INTO projects (project_id, project_name, manager_id, version_number, internal_code) VALUES (501, 'Office Renovation', 103, 1, 'OFF-001');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_critical, sprint_id) VALUES (1002, 501, 'Paint Walls', 103, TRUE, 1);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, is_private, thread_id) VALUES (9002, 1002, 'Almost finished', 103, FALSE, 1);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, efficiency_score, hours_logged) VALUES (2002, 501, 103, 'Project Coordinator', 95, 40);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN efficiency_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN hours_logged SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN floor_number SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN is_private SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_critical SET DEFAULT FALSE;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;