DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INT,
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100),
    home_address VARCHAR(255),
    bank_account_number VARCHAR(50),
    ssn_last_four VARCHAR(4),
    job_title VARCHAR(100),
    manager_id INT REFERENCES employees(emp_id),
    years_experience INT,
    primary_language VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INT,
    status VARCHAR(50),
    priority INT,
    owner_id INT REFERENCES employees(emp_id),
    is_internal BOOLEAN DEFAULT TRUE,
    category VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_level INT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INT,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO employee_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;

INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Engineering', 'ENG', 'Floor 1');
INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Marketing', 'MKT', 'Floor 2');
INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Sales', 'SLS', 'Floor 3');
INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('HR', 'HRD', 'Floor 4');
INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Finance', 'FIN', 'Floor 5');

INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, 'Specialist');
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Diana', 'Prince', 'diana@example.com', 3, 'Analyst');
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Evan', 'Wright', 'evan@example.com', 4, 'Director');

INSERT INTO projects (project_name, description, status, priority) VALUES ('Migration A', 'Database Migration', 'In Progress', 1);
INSERT INTO projects (project_name, description, status, priority) VALUES ('Marketing Launch', 'Q3 Launch', 'Planned', 2);
INSERT INTO projects (project_name, description, status, priority) VALUES ('Sales Report', 'Monthly Report', 'Active', 3);
INSERT INTO projects (project_name, description, status, priority) VALUES ('HR Portal', 'Employee System', 'Completed', 1);
INSERT INTO projects (project_name, description, status, priority) VALUES ('Finance Audit', 'Year End', 'Active', 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Schema Creation', 2, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Ad Campaign', 3, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Revenue Check', 4, 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Payroll Config', 5, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (5, 'Ledger Balance', 5, 25);

INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (1, 2, 'Developer', 100);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (2, 3, 'Coordinator', 50);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (3, 4, 'Analyst', 75);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (4, 5, 'Manager', 25);