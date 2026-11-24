DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 200000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('John', 'Doe', 'jdoe@example.com', 85000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Jane', 'Smith', 'jsmith@example.com', 95000.00, 'ENG');
INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, manager_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 150000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, manager_id) VALUES ('Database Upgrade', '2024-01-01', '2024-06-01', 'PLANNED', 50000.00, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Schema Design', 1, 40, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Data Migration', 2, 80, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Risk Assessment', 1, 20, 1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Brown', 'abrown@example.com', 72000.00, 'HR');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'White', 'bwhite@example.com', 78000.00, 'HR');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 1, 'Project Manager');
UPDATE employees SET salary = salary * 1.05 WHERE department_code = 'ENG';
UPDATE projects SET status = 'COMPLETED' WHERE status = 'IN_PROGRESS' AND end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = priority + 1 WHERE estimated_hours > 50;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Tokyo', 300000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_code, job_title) VALUES ('Charlie', 'Green', 'cgreen@example.com', 65000.00, 'OPS', 'Analyst');
INSERT INTO employees (first_name, last_name, email, salary, department_code, job_title) VALUES ('David', 'Black', 'dblack@example.com', 68000.00, 'OPS', 'Junior Analyst');
UPDATE projects SET description = 'Main database structural overhaul' WHERE project_id = 1;
UPDATE projects SET description = 'PostgreSQL version migration' WHERE project_id = 2;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
INSERT INTO employees (first_name, last_name, email, salary, department_code, job_title) VALUES ('Eve', 'Yellow', 'eyellow@example.com', 90000.00, 'ENG', 'Lead Developer');
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE projects SET priority_level = 5 WHERE project_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 2;
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 15 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 3;
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Training Program', '2024-02-01', 'NEW', 10000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Blue', 'fblue@example.com', 50000.00);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN notes TEXT;
UPDATE departments SET is_active = TRUE WHERE department_id > 0;
UPDATE employees SET termination_date = NULL WHERE employee_id > 0;
UPDATE projects SET security_classification = 'PUBLIC' WHERE project_id > 0;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(50);
COMMIT;