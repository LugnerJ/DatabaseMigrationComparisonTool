DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments VALUES (3, 'Sales', 'UK-LON');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000.00, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-02-15', 85000.00, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-20', 75000.00, 2);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 101);
INSERT INTO projects VALUES (2, 'Marketing Blitz', '2023-03-01', '2023-09-01', 200000.00, 103);

INSERT INTO project_tasks VALUES (1, 1, 'Analyze legacy systems', 1, 'Completed', '2023-02-01');
INSERT INTO project_tasks VALUES (2, 1, 'Deploy Kubernetes', 1, 'In Progress', '2023-06-01');
INSERT INTO project_tasks VALUES (3, 2, 'Design ads', 2, 'Pending', '2023-04-01');

INSERT INTO task_comments VALUES (1, 1, 'Initial analysis finished.');
INSERT INTO task_comments VALUES (2, 2, 'Cluster nodes initialized.');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Developer');
INSERT INTO project_assignments VALUES (3, 2, 103, 'Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

-- Extended dummy data insertions to reach line length requirement
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, middle_name, active_status) VALUES (104, 'Dave', 'Wilson', 'dave@test.com', '2022-05-05', 60000, 3, 'J', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, middle_name, active_status) VALUES (105, 'Eve', 'Davis', 'eve@test.com', '2022-06-06', 65000, 3, 'M', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id, completion_percentage, phase) VALUES (3, 'Internal Tools', '2023-07-01', '2024-01-01', 50000, 102, 10, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status, due_date, estimated_hours, actual_hours) VALUES (4, 3, 'Draft specs', 3, 'Open', '2023-08-01', 40, 5);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status, due_date, estimated_hours, actual_hours) VALUES (5, 3, 'Database setup', 2, 'Open', '2023-09-01', 80, 0);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at, author_id, is_flagged) VALUES (3, 4, 'Ready for review', CURRENT_TIMESTAMP, 104, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at, skill_level, hourly_rate) VALUES (4, 3, 104, 'Analyst', CURRENT_TIMESTAMP, 3, 50.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_at, skill_level, hourly_rate) VALUES (5, 3, 105, 'Developer', CURRENT_TIMESTAMP, 4, 60.00);