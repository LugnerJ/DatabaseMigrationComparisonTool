DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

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
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-10', 85000.00, TRUE, 5);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@example.com', 1, '2021-03-15', 75000.00, TRUE, 4);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@example.com', 2, '2019-07-20', 60000.00, TRUE, 3);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@example.com', 3, '2022-02-01', 55000.00, TRUE, 4);
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 'edward@example.com', 1, '2023-05-10', 95000.00, TRUE, 5);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1, 101);
INSERT INTO projects VALUES (2, 'Database Optimization', '2024-02-01', '2024-06-30', 'Planning', 2, 105);
INSERT INTO projects VALUES (3, 'Q1 Marketing', '2024-01-01', '2024-03-31', 'Completed', 3, 103);
INSERT INTO projects VALUES (4, 'Hiring Drive', '2024-04-01', '2024-09-30', 'Not Started', 2, 104);
INSERT INTO projects VALUES (5, 'Office Move', '2024-05-01', '2024-08-31', 'Planning', 3, 101);

INSERT INTO tasks VALUES (1, 1, 'Setup Instances', 102, '2024-02-01 10:00:00', FALSE, 40);
INSERT INTO tasks VALUES (2, 1, 'Migrate Schema', 101, '2024-03-01 10:00:00', FALSE, 80);
INSERT INTO tasks VALUES (3, 2, 'Identify Bottlenecks', 105, '2024-03-15 17:00:00', FALSE, 20);
INSERT INTO tasks VALUES (4, 3, 'Campaign Creative', 103, '2024-02-15 12:00:00', TRUE, 30);
INSERT INTO tasks VALUES (5, 4, 'Interview Candidates', 104, '2024-06-01 09:00:00', FALSE, 100);

INSERT INTO task_comments VALUES (1, 1, 'Started provisioning', 102, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 2, 'Waiting for network access', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (3, 4, 'Design approved', 103, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (4, 5, 'Resumes received', 104, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5, 3, 'High load identified', 105, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 2, 105, 'Architect', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (4, 3, 103, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5, 4, 104, 'Coordinator', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'Medium';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;