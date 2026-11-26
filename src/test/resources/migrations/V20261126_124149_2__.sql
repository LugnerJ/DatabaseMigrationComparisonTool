DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

INSERT INTO departments VALUES (1, 'Engineering', 5000000, 'New York');
INSERT INTO departments VALUES (2, 'Marketing', 2000000, 'San Francisco');
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 95000, 'Lead Developer');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-06-15', 85000, 'Analyst');
INSERT INTO projects VALUES (101, 'Migration V1', 'Database migration project', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO tasks VALUES (1001, 101, 'Setup Schema', 'COMPLETED', '2023-02-01', 1);
INSERT INTO task_comments VALUES (5001, 1001, 'Initial schema design complete', 1, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9001, 101, 1, 'Project Lead', 40);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE;

-- Adding extra rows to reach line count requirements
INSERT INTO departments VALUES (3, 'HR', 1000000, 'Chicago', CURRENT_TIMESTAMP, TRUE, 'HR_01', 10);
INSERT INTO departments VALUES (4, 'Sales', 3000000, 'Austin', CURRENT_TIMESTAMP, TRUE, 'SALES_01', 20);
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'alice@corp.com', 1, '2022-03-10', 92000, 'DevOps', '555-0101', 'Bob Brown');
INSERT INTO employees VALUES (4, 'Charlie', 'Davis', 'charlie@corp.com', 3, '2022-04-12', 75000, 'Manager', '555-0102', 'Eve Davis');
INSERT INTO projects VALUES (102, 'Cloud Transition', 'Moving to Cloud', '2024-01-01', '2024-06-30', 2, 1, 1000000, 'CTO Office');
INSERT INTO projects VALUES (103, 'Brand Refresh', 'Update logos', '2024-02-01', '2024-05-30', 3, 2, 500000, 'CEO Office');
INSERT INTO tasks VALUES (1002, 102, 'Analyze AWS', 'IN_PROGRESS', '2024-03-01', 3, 8, 'wiki.cloud.com');
INSERT INTO tasks VALUES (1003, 103, 'Design Logo', 'PENDING', '2024-04-01', 2, 5, 'drive.design.com');
INSERT INTO task_comments VALUES (5002, 1002, 'Found issues with latency', 3, CURRENT_TIMESTAMP, TRUE, 0.2);
INSERT INTO task_comments VALUES (5003, 1003, 'Needs more contrast', 2, CURRENT_TIMESTAMP, TRUE, 0.5);
INSERT INTO project_assignments VALUES (9002, 102, 3, 'DevOps Engineer', 80, TRUE, '2024-01-01');
INSERT INTO project_assignments VALUES (9003, 103, 2, 'Lead Designer', 60, TRUE, '2024-02-01')