DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(255)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    project_lead INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    percent_allocation INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget, head_of_dept) VALUES ('Engineering', 'Building A', 500000.00, 'John Doe');
INSERT INTO departments (name, location, budget, head_of_dept) VALUES ('Human Resources', 'Building B', 150000.00, 'Jane Smith');
INSERT INTO departments (name, location, budget, head_of_dept) VALUES ('Marketing', 'Building C', 200000.00, 'Robert Brown');

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Johnson', 'alice@company.com', 1, 95000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Williams', 'bob@company.com', 1, 85000.00, 'Junior Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000.00, 'HR Specialist');

INSERT INTO projects (name, description, status, priority, budget_allocated) VALUES ('Migration Alpha', 'Database cloud transition', 'In Progress', 1, 50000.00);
INSERT INTO projects (name, description, status, priority, budget_allocated) VALUES ('Beta Release', 'Feature implementation', 'Planning', 2, 30000.00);

INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_level) VALUES (1, 'Schema Design', '2023-12-01', 40, 5);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_level) VALUES (1, 'Data Mapping', '2023-12-15', 80, 8);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_level) VALUES (2, 'Interface Mockups', '2024-01-10', 20, 3);

INSERT INTO project_assignments (project_id, emp_id, role_assigned, percent_allocation) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, percent_allocation) VALUES (1, 2, 'Developer', 50);
INSERT INTO project_assignments (project_id, emp_id, role_assigned, percent_allocation) VALUES (2, 3, 'HR Consultant', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN note TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;

-- Final cleanup verification placeholders
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;