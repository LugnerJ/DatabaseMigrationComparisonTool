DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS base_employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE base_employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_code VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_head_id INTEGER,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15,2),
    CONSTRAINT fk_head FOREIGN KEY (dept_head_id) REFERENCES base_employees(employee_id)
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES company_projects(project_id),
    CONSTRAINT fk_emp FOREIGN KEY (employee_id) REFERENCES base_employees(employee_id)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    resource_name VARCHAR(255),
    purchase_date DATE,
    serial_number VARCHAR(100),
    is_leased BOOLEAN,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES company_departments(dept_id)
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    priority VARCHAR(20),
    completed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_emp_assign FOREIGN KEY (employee_id) REFERENCES base_employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    assigned_to_id INTEGER,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES company_projects(project_id),
    CONSTRAINT fk_emp_task FOREIGN KEY (assigned_to_id) REFERENCES base_employees(employee_id)
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO base_employees (employee_id, first_name, last_name, email, salary, job_title) 
VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 75000.00, 'Developer');

INSERT INTO base_employees (employee_id, first_name, last_name, email, salary, job_title) 
VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 82000.00, 'Manager');

INSERT INTO company_departments (dept_name, dept_head_id, office_location, budget_limit) 
VALUES ('Engineering', 102, 'Building A', 500000.00);

INSERT INTO company_projects (project_name, start_date, status, priority_level) 
VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_status, assigned_to_id) 
VALUES (1, 'Setup Environment', 40, 35, 'Completed', 101);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_status, assigned_to_id) 
VALUES (1, 'Database Schema', 80, 0, 'Pending', 101);

INSERT INTO employee_assignments (employee_id, task_description, deadline, priority, completed) 
VALUES (101, 'Security Patching', '2023-12-31 23:59:59', 'High', FALSE);

INSERT INTO department_resources (dept_id, resource_name, purchase_date, serial_number, is_leased) 
VALUES (1, 'Server Rack 01', '2022-05-15', 'SR-998877', FALSE);

ALTER TABLE base_employees ADD COLUMN IF NOT EXISTS office_extension VARCHAR(10);
ALTER TABLE base_employees ADD COLUMN IF NOT EXISTS home_address VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15,2);
ALTER TABLE employee_assignments ADD COLUMN IF NOT EXISTS supervisor_notes TEXT;
ALTER TABLE employee_assignments ADD COLUMN IF NOT EXISTS risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS maintenance_contract_expiry DATE;
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(50);