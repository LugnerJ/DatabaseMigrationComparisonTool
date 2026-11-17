DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    job_title VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage INTEGER,
    is_active BOOLEAN
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_members TO staff_user;
GRANT SELECT, UPDATE(status) ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, 'ENG-001');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000, CURRENT_TIMESTAMP, 'HR-002');
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 250000, CURRENT_TIMESTAMP, 'FIN-003');

INSERT INTO employees VALUES (101, 'Alice Smith', 'alice@company.com', 'Manager', 1, 95000, '2020-01-15', '555-0101');
INSERT INTO employees VALUES (102, 'Bob Jones', 'bob@company.com', 'Developer', 1, 75000, '2021-03-22', '555-0102');
INSERT INTO employees VALUES (103, 'Charlie Brown', 'charlie@company.com', 'Recruiter', 2, 60000, '2022-06-10', '555-0103');

INSERT INTO projects VALUES (501, 'Cloud Migration', 'Moving servers to cloud', '2023-01-01', '2023-12-31', 50000, 'Active', 1);
INSERT INTO projects VALUES (502, 'Internal Audit', 'Quarterly review', '2023-02-01', '2023-05-01', 10000, 'Planning', 2);

INSERT INTO tasks VALUES (1001, 501, 102, 'Set up AWS environment', 'Configure VPC and IAM', 1, 40, 'In Progress', '2023-04-01 17:00:00');
INSERT INTO tasks VALUES (1002, 501, 102, 'Migrate Database', 'Dump and restore', 2, 80, 'Pending', '2023-05-01 17:00:00');

INSERT INTO project_members VALUES (1, 501, 101, 'Project Lead', '2023-01-01');
INSERT INTO project_members VALUES (2, 501, 102, 'Lead Developer', '2023-01-01');

INSERT INTO task_comments VALUES (9001, 1001, 101, 'Ensure security groups are locked down.', '2023-03-20 10:00:00');
INSERT INTO task_comments VALUES (9002, 1001, 102, 'Acknowledged, starting now.', '2023-03-20 11:00:00');

INSERT INTO project_assignments VALUES (7001, 501, 102, 100, true);
INSERT INTO project_assignments VALUES (7002, 502, 103, 50, true);

UPDATE departments SET budget = 550000 WHERE dept_id = 1;
UPDATE employees SET base_salary = 98000 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 502;
UPDATE tasks SET status = 'Done' WHERE task_id = 1001;
UPDATE project_assignments SET allocation_percentage = 80 WHERE assignment_id = 7001;

SELECT * FROM employees WHERE dept_id = 1;
SELECT * FROM tasks WHERE status = 'Pending';
SELECT * FROM projects WHERE budget_allocated > 20000;
SELECT * FROM departments;
SELECT * FROM task_comments;

ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);

-- Finalizing structural setup with metadata
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9003, 1002, 101, 'Prepare for migration window.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9004, 1002, 102, 'Window confirmed for Friday.', CURRENT_TIMESTAMP)