DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    comments TEXT
);

CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_logs TO admin_user;

GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON employees TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;

INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Human Resources', 'HR', 'Charlie Brown', 150000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Mark', 'Wilson', 'mark.w@corp.com', 2, 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Sara', 'Davis', 'sara.d@corp.com', 3, 65000, 'HR Coordinator');

INSERT INTO projects (title, description, start_date, deadline, status, department_id) VALUES ('System Migration', 'Migrate DB to Postgres', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, deadline, status, department_id) VALUES ('Campaign 2024', 'Annual marketing campaign', '2024-01-15', '2024-06-30', 'Planning', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Initial Schema Design', 1, 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Data Migration Scripting', 2, 1, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (2, 'Draft Ad Content', 3, 2, 20);

INSERT INTO employee_logs (employee_id, action_type, details) VALUES (1, 'LOGIN', 'User logged in from secure terminal');
INSERT INTO employee_logs (employee_id, action_type, details) VALUES (2, 'UPDATE_RECORD', 'Updated employee salary information');
INSERT INTO employee_logs (employee_id, action_type, details) VALUES (3, 'CREATE_TASK', 'Created task for Marketing Campaign');

ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP;

UPDATE departments SET location = 'New York' WHERE code = 'ENG';
UPDATE departments SET location = 'San Francisco' WHERE code = 'MKT';
UPDATE departments SET location = 'Remote' WHERE code = 'HR';

UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'jane.smith@corp.com';

UPDATE projects SET priority_level = 5 WHERE status = 'In Progress';
UPDATE projects SET priority_level = 3 WHERE status = 'Planning';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Campaign Manager');

-- Final sanity check on structure integrity and object existence
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM employee_logs;
SELECT rolname FROM pg_roles WHERE rolname IN ('admin_user', 'viewer_user');