DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user_01;
DROP ROLE IF EXISTS project_user_02;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_status_history (
    history_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_by INT REFERENCES employees(emp_id),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER project_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_status_history TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON task_status_history TO developer_role;

GRANT manager_role TO project_user_01;
GRANT developer_role TO project_user_02;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 1001, NOW(), NOW());
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 1002, NOW(), NOW());
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000, 1, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-06-15', 80000, 1, TRUE);
INSERT INTO projects VALUES (5001, 'Migration Core', '2023-01-01', '2023-12-31', 101, 'In Progress', 1);
INSERT INTO tasks VALUES (9001, 5001, 'Setup DB', 102, '2023-02-01', 40, FALSE);
INSERT INTO tasks VALUES (9002, 5001, 'Write Queries', 102, '2023-03-01', 80, FALSE);
INSERT INTO task_comments VALUES (1, 9001, 'Initiating tasks', 101, NOW());
INSERT INTO task_status_history VALUES (1, 9001, 'Pending', 'In Progress', 102, NOW());
INSERT INTO project_assignments VALUES (1, 5001, 101, 'Project Manager', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 5001, 102, 'Backend Dev', '2023-01-02');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN difficulty_score INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_code INT;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE task_status_history ADD COLUMN comment_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_factor INT;
ALTER TABLE tasks ADD COLUMN priority_rank INT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;