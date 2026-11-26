DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, '2020-02-01');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2021-03-01', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-04-01', 75000.00, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 'IN_PROGRESS', 1);
INSERT INTO tasks VALUES (1001, 500, 'Setup Infrastructure', 'Setup AWS env', 101, '2023-06-01', FALSE);
INSERT INTO project_assignments VALUES (1, 500, 101, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);

INSERT INTO departments (department_id, name, location, budget, established_date) VALUES (3, 'Marketing', 'Building C', 200000.00, '2020-03-01');
INSERT INTO departments (department_id, name, location, budget, established_date) VALUES (4, 'Sales', 'Building C', 300000.00, '2020-04-01');
INSERT INTO departments (department_id, name, location, budget, established_date) VALUES (5, 'Support', 'Building D', 150000.00, '2020-05-01');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, active) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 3, '2022-01-01', 65000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, active) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@corp.com', 4, '2022-02-01', 70000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, active) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', 5, '2022-03-01', 60000.00, TRUE);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (501, 'Website Redesign', '2023-02-01', '2023-12-01', 'PLANNED', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (502, 'Security Audit', '2023-03-01', '2023-09-01', 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (503, 'Data Warehouse', '2023-04-01', '2024-04-01', 'PLANNED', 3);

INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, completed) VALUES (1002, 501, 'Draft wireframes', 'Need UI mockups', 103, '2023-07-01', FALSE);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, completed) VALUES (1003, 502, 'Vulnerability scan', 'Scan all ports', 101, '2023-08-01', FALSE);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, completed) VALUES (1004, 503, 'Schema design', 'Define dimensions', 102, '2023-09-01', FALSE);

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1001, 101, 'Started working on VPC');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1002, 103, 'Wireframes are ready for review');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 1003, 101, 'Scan complete, findings attached');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 501, 103, 'Designer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (3, 502, 101, 'Security Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (4, 503, 102, 'Database Admin');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Member';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;