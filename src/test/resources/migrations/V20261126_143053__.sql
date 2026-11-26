DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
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
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 95000, 'Senior Engineer');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Bob', 'Jones', 'bob.jones@corp.com', 1, '2021-03-22', 85000, 'Engineer');

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) 
VALUES ('Database Migration', 'Migrate internal systems to PostgreSQL 16', '2023-10-01', '2024-10-01', 1, 'In Progress');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, completed, notes)
VALUES (1, 'Schema Design', 1, '2023-11-01', 1, TRUE, 'Define primary keys and relations');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, completed, notes)
VALUES (1, 'User Migration', 2, '2023-12-01', 2, FALSE, 'Export and import existing users');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, completed, notes)
VALUES (1, 'Optimization', 1, '2024-01-01', 3, FALSE, 'Index tuning and query refactoring');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, completed, notes)
VALUES (1, 'Security Review', 2, '2024-02-01', 1, FALSE, 'Audit all user roles');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, priority, completed, notes)
VALUES (1, 'Final Testing', 1, '2024-03-01', 1, FALSE, 'Run regression tests');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE projects SET priority_level = 5 WHERE title = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Schema Design';
UPDATE project_tasks SET estimated_hours = 80 WHERE title = 'User Migration';
UPDATE project_tasks SET estimated_hours = 120 WHERE title = 'Optimization';
UPDATE project_tasks SET estimated_hours = 60 WHERE title = 'Security Review';
UPDATE project_tasks SET estimated_hours = 100 WHERE title = 'Final Testing';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Contributor';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_dept_name ON departments(name);

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET performance_rating = 5 WHERE first_name = 'Alice';
UPDATE employees SET performance_rating = 4 WHERE first_name = 'Bob';
UPDATE projects SET budget_estimate = 75000.00 WHERE title = 'Database Migration';
UPDATE departments SET manager_email = 'alice.smith@corp.com' WHERE name = 'Engineering';
UPDATE departments SET manager_email = 'bob.jones@corp.com' WHERE name = 'Marketing';