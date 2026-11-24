DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_alpha;
GRANT analyst_role TO db_user_beta;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INT,
    priority_level SMALLINT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    commenter_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'ENG-01', 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, 'MKT-02', 102);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, is_active) 
VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 82000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', '2023-12-31', 100000, 1, 'CTO Office', 'North');
INSERT INTO projects VALUES (2, 'Website Overhaul', 'Update customer portal', '2023-06-01', '2024-06-01', 50000, 2, 'Marketing Lead', 'South');

INSERT INTO tasks VALUES (501, 1, 101, 'Setup Kubernetes', 'In Progress', '2023-09-01', 40, 5, FALSE);
INSERT INTO tasks VALUES (502, 2, 102, 'Draft Landing Page', 'Not Started', '2023-10-01', 20, 3, FALSE);

INSERT INTO project_assignments VALUES (1001, 1, 101, 'Lead Architect', '2023-01-05', 120);
INSERT INTO project_assignments VALUES (1002, 2, 102, 'Content Creator', '2023-06-05', 80);

INSERT INTO task_comments VALUES (9001, 501, 101, 'Cluster initialized successfully.', CURRENT_TIMESTAMP, 'Internal');
INSERT INTO task_comments VALUES (9002, 502, 102, 'Need assets from design team.', CURRENT_TIMESTAMP, 'Public');

COMMIT;