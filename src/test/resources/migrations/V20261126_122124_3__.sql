DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    manager_name VARCHAR(100),
    department_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(50),
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    budget_allocated INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    created_by VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, budget, location, department_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG-01');
INSERT INTO departments (name, budget, location, department_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT-01');

INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Senior Engineer', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Data Analyst', 1);

INSERT INTO projects (title, start_date, status, budget_allocated, owner_id) VALUES ('Database Migration', '2023-01-01', 'In Progress', 50000, 1);
INSERT INTO projects (title, start_date, status, budget_allocated, owner_id) VALUES ('Q4 Reporting', '2023-10-01', 'Planning', 10000, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed, complexity_score) VALUES (1, 'Schema Design', 1, TRUE, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed, complexity_score) VALUES (1, 'Data Migration', 1, FALSE, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed, complexity_score) VALUES (2, 'Drafting PPT', 2, FALSE, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO departments (name, budget, location, department_code) VALUES ('HR', 100000.00, 'Building C', 'HR-01');
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 'HR Manager', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, complexity_score) VALUES (1, 'Final Cleanup', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, complexity_score) VALUES (2, 'Review Draft', 2, 4);

UPDATE employees SET salary = 95000 WHERE id = 1;
UPDATE employees SET salary = 85000 WHERE id = 2;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE departments SET location = 'Building D' WHERE department_code = 'ENG-01';
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;

INSERT INTO employee_departments (employee_id, department_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO employee_departments (employee_id, department_id, role_name) VALUES (2, 1, 'Support');

COMMIT;