DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS qa_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER qa_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

GRANT SELECT ON departments TO qa_user;
GRANT SELECT ON employees TO qa_user;
GRANT SELECT ON projects TO qa_user;
GRANT SELECT ON tasks TO qa_user;
GRANT SELECT ON task_comments TO qa_user;
GRANT SELECT ON project_assignments TO qa_user;

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Design', 'London', 250000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (3, 'Marketing', 'Paris', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 72000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level) VALUES (502, 'Website Redesign', '2023-06-01', '2023-09-30', 2, 'Planning', 2);

INSERT INTO tasks (task_id, project_id, task_title, description, due_date, assigned_to, completed) VALUES (1001, 501, 'Setup Kubernetes', 'Configure cluster nodes', '2023-05-20', 101, FALSE);
INSERT INTO tasks (task_id, project_id, task_title, description, due_date, assigned_to, completed) VALUES (1002, 501, 'Database Migration', 'Migrate production data', '2023-06-15', 102, FALSE);
INSERT INTO tasks (task_id, project_id, task_title, description, due_date, assigned_to, completed) VALUES (1003, 502, 'UI Mockups', 'Draft main landing page', '2023-07-01', 103, FALSE);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5001, 1001, 101, 'Initial setup is done.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5002, 1001, 102, 'Waiting for security approval.');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (8001, 101, 501, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (8002, 102, 501, 'DBA');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_name) VALUES (8003, 103, 502, 'Lead Designer');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_allocation INTEGER;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE employees SET seniority_level = 'Mid' WHERE salary <= 80000;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1003;
UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE departments SET manager_id = 103 WHERE department_id = 2;
UPDATE project_assignments SET weekly_hours_allocation = 40 WHERE role_name = 'Lead Engineer';
UPDATE project_assignments SET weekly_hours_allocation = 20 WHERE role_name = 'DBA';
UPDATE project_assignments SET weekly_hours_allocation = 30 WHERE role_name = 'Lead Designer';