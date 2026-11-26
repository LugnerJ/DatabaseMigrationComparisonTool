DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 400000);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Tokyo', 150000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-07-10', 80000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2021-05-30', 70000, 'Sales Rep');

INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, manager_id) 
VALUES ('Alpha', '2023-01-01', '2023-12-31', 'In Progress', 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, manager_id) 
VALUES ('Beta', '2023-06-01', '2024-06-01', 'Planning', 50000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, manager_id) 
VALUES ('Gamma', '2023-03-01', '2023-09-01', 'Completed', 75000, 4);

INSERT INTO tasks (project_id, title, description, priority, deadline, assigned_to) 
VALUES (1, 'Database Schema', 'Design the new schema', 1, '2023-10-01 17:00:00', 2);
INSERT INTO tasks (project_id, title, description, priority, deadline, assigned_to) 
VALUES (1, 'API Documentation', 'Write swagger specs', 2, '2023-10-15 17:00:00', 2);
INSERT INTO tasks (project_id, title, description, priority, deadline, assigned_to) 
VALUES (2, 'Initial UI', 'Create wireframes', 1, '2023-11-01 17:00:00', 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Will start tomorrow');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Full Stack Dev');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE projects SET priority_level = 2 WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG' WHERE department_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members ADD COLUMN security_clearance INTEGER DEFAULT 0;
ALTER TABLE staff_members ALTER COLUMN job_title SET DEFAULT 'Junior';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;