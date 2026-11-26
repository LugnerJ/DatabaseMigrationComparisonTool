DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    budget_allocation NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_employee_id INT REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    access_level INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_roles TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON employee_roles TO auditor_user;

ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Marketing', 'Building B', 102);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('HR', 'Building C', 103);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Finance', 'Building D', 104);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Sales', 'Building E', 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 3, 60000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 4, 88000.00);

INSERT INTO projects (project_name, status, budget_allocation) VALUES ('Migration Alpha', 'Active', 50000.00);
INSERT INTO projects (project_name, status, budget_allocation) VALUES ('Beta Release', 'Planning', 75000.00);
INSERT INTO projects (project_name, status, budget_allocation) VALUES ('Gamma Cleanup', 'Paused', 25000.00);
INSERT INTO projects (project_name, status, budget_allocation) VALUES ('Delta Security', 'Active', 120000.00);
INSERT INTO projects (project_name, status, budget_allocation) VALUES ('Epsilon UI', 'Finished', 40000.00);

INSERT INTO project_tasks (project_id, task_description, completion_percentage) VALUES (1, 'Schema Design', 100);
INSERT INTO project_tasks (project_id, task_description, completion_percentage) VALUES (1, 'Data Migration', 50);
INSERT INTO project_tasks (project_id, task_description, completion_percentage) VALUES (2, 'Initial Planning', 20);
INSERT INTO project_tasks (project_id, task_description, completion_percentage) VALUES (3, 'Log Parsing', 80);
INSERT INTO project_tasks (project_id, task_description, completion_percentage) VALUES (4, 'Firewall Setup', 10);