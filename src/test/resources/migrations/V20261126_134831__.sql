DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building C', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building D', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building E', 150000);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 80000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-20', 1, 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@company.com', '2021-03-10', 2, 60000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Bob', 'Wilson', 'bob.wilson@company.com', '2018-11-01', 3, 75000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', '2022-07-01', 4, 70000, 'Ops Manager');

INSERT INTO projects (proj_name, start_date, end_date, priority, manager_id, dept_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 2, 1);
INSERT INTO projects (proj_name, start_date, end_date, priority, manager_id, dept_id) VALUES ('Beta', '2023-02-01', '2023-11-30', 2, 2, 1);

INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, effort_hours) VALUES (1, 'Requirement Analysis', 1, '2023-02-01', 40);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, effort_hours) VALUES (1, 'Database Design', 1, '2023-03-01', 80);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, effort_hours) VALUES (2, 'Frontend UI', 2, '2023-04-01', 120);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN effort_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(proj_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

UPDATE departments SET budget = budget * 1.1 WHERE dept_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Developer';
UPDATE project_tasks SET effort_hours = 100 WHERE task_name = 'Database Design';
UPDATE projects SET status = 'active' WHERE proj_id = 1;

INSERT INTO project_members (proj_id, emp_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (proj_id, emp_id, role) VALUES (1, 2, 'Project Manager');
INSERT INTO project_members (proj_id, emp_id, role) VALUES (2, 2, 'Project Manager');