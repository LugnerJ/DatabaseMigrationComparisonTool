DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_by INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;
GRANT SELECT ON projects TO staff_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 150000.00, 'Building C', 'HR01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Building D', 'SLS01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 200000.00, 'Building E', 'FIN01');

INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Engineer', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Engineer', FALSE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 'Marketing Lead', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (3, 'David', 'Davis', 'david@company.com', 'HR Manager', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, is_manager) VALUES (4, 'Eve', 'Evans', 'eve@company.com', 'Sales Rep', FALSE);

INSERT INTO projects (name, start_date, end_date, status, department_id, priority, budget_allocated) VALUES ('Migration Project', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 1, 100000.00);
INSERT INTO projects (name, start_date, end_date, status, department_id, priority, budget_allocated) VALUES ('New Website', '2023-02-01', '2023-06-01', 'PLANNING', 2, 2, 50000.00);
INSERT INTO projects (name, start_date, end_date, status, department_id, priority, budget_allocated) VALUES ('Payroll System', '2023-03-01', '2023-09-01', 'ACTIVE', 5, 1, 75000.00);
INSERT INTO projects (name, start_date, end_date, status, department_id, priority, budget_allocated) VALUES ('Recruitment Drive', '2023-04-01', '2023-05-01', 'ACTIVE', 3, 3, 20000.00);
INSERT INTO projects (name, start_date, end_date, status, department_id, priority, budget_allocated) VALUES ('Sales Expansion', '2023-05-01', '2023-11-01', 'PLANNING', 4, 2, 40000.00);

INSERT INTO project_tasks (project_id, description, deadline, is_completed, assigned_by, estimated_hours) VALUES (1, 'Fix database connectivity', '2023-05-01', FALSE, 1, 20);
INSERT INTO project_tasks (project_id, description, deadline, is_completed, assigned_by, estimated_hours) VALUES (1, 'Optimize queries', '2023-06-01', FALSE, 1, 40);
INSERT INTO project_tasks (project_id, description, deadline, is_completed, assigned_by, estimated_hours) VALUES (2, 'Design mockups', '2023-04-15', TRUE, 3, 15);
INSERT INTO project_tasks (project_id, description, deadline, is_completed, assigned_by, estimated_hours) VALUES (3, 'Calculate taxes', '2023-08-01', FALSE, 1, 30);
INSERT INTO project_tasks (project_id, description, deadline, is_completed, assigned_by, estimated_hours) VALUES (4, 'Post job ads', '2023-04-10', TRUE, 4, 10);

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 3, 'Marketing Specialist');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (3, 1, 'Technical Advisor');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (4, 4, 'Coordinator');

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);