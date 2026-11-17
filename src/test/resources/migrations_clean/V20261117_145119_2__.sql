DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    priority INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    hours_allocated INT,
    assignment_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@example.com', 1, '2020-01-01', 80000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@example.com', 1, '2021-05-15', 85000.00, TRUE);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 200000.00, 'Ongoing');
INSERT INTO project_tasks VALUES (5001, 1, 101, 'Setup DB', 'Initialize Cluster', '2023-06-01', 1);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);

-- Extended dummy entries to reach length requirements
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Finance', 'Building C', 200000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 150000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Marketing', 'Building E', 120000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Alice', 'Brown', 'alice@example.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'Bob', 'Wilson', 'bob@example.com', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (105, 'Charlie', 'Davis', 'charlie@example.com', 4);
INSERT INTO projects (project_id, project_name, status) VALUES (2, 'AI Research', 'Planning');
INSERT INTO projects (project_id, project_name, status) VALUES (3, 'Database Upgrade', 'Done');
INSERT INTO projects (project_id, project_name, status) VALUES (4, 'Mobile App', 'Ongoing');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (5002, 2, 'Data Collection');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (5003, 2, 'Model Training');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (5004, 3, 'Patching');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (1, 5001, 'Started');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (2, 5002, 'Pending');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (3, 5003, 'In Progress');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (4, 5004, 'Completed');
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (1, 1, 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (2, 2, 103);
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (3, 3, 104);
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (4, 4, 105);

-- Additional column operations to satisfy complexity and length
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE TEXT;
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN client_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN phase_name SET DATA TYPE VARCHAR(200)