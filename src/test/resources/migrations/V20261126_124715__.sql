DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 75000, '2021-05-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Emily', 'Davis', 'emily.d@corp.com', 68000, '2022-08-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Michael', 'Wilson', 'michael.w@corp.com', 95000, '2018-11-12', 4);

INSERT INTO projects (title, status, start_date, end_date, manager_id) VALUES ('Apollo', 'Active', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (title, status, start_date, end_date, manager_id) VALUES ('Zeus', 'Planning', '2023-06-01', '2025-06-01', 2);
INSERT INTO projects (title, status, start_date, end_date, manager_id) VALUES ('Titan', 'Completed', '2022-01-01', '2022-12-31', 5);

INSERT INTO project_members (project_id, employee_id, role, assigned_date) VALUES (1, 1, 'Lead', '2023-01-02');
INSERT INTO project_members (project_id, employee_id, role, assigned_date) VALUES (1, 2, 'Developer', '2023-01-02');
INSERT INTO project_members (project_id, employee_id, role, assigned_date) VALUES (2, 3, 'Analyst', '2023-06-05');

INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'Setup DB', 'Initialize base schema', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (2, 'Market Research', 'Competitor analysis', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (2, 'Strategy', 'Create timeline', 3, '2023-08-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (3, 'Closing Report', 'Document findings', 5, '2023-01-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;