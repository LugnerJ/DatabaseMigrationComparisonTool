DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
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
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline DATE,
    priority_index INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employees TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT, INSERT ON project_tasks TO worker_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_members TO manager_role;
GRANT worker_role TO junior_dev;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW());
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, NOW());
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, NOW());

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'Lead Dev', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 75000, 'Junior Dev', TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-20', 80000, 'UI Designer', TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 100000, 'IN_PROGRESS');
INSERT INTO projects VALUES (2, 'New Website', '2023-02-01', '2023-06-01', 2, 50000, 'PLANNING');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completed, deadline, priority_index) VALUES (1, 'Setup AWS', 40, 10, FALSE, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completed, deadline, priority_index) VALUES (1, 'Database Schema', 60, 0, FALSE, '2023-03-01', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completed, deadline, priority_index) VALUES (2, 'Wireframes', 20, 20, TRUE, '2023-02-15', 1);

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 102, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 103, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;