DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building A', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Mike', 'Brown', 'mike.brown@corp.com', '2019-11-05', 2);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('UI Overhaul', '2023-06-01', '2023-09-01', 'Planned');

INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Setup VPC', 'Configure the virtual cloud environment', 3, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Migrate DB', 'Move production data', 3, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (2, 'Design wireframes', 'Create new UI layouts', 2, '2023-07-01');

INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (2, 2, 'Frontend Developer');

INSERT INTO employee_details (emp_id, address_line1, city, state, zip_code, phone_number) VALUES (1, '123 Maple St', 'New York', 'NY', '10001', '555-0101');
INSERT INTO employee_details (emp_id, address_line1, city, state, zip_code, phone_number) VALUES (2, '456 Oak Ave', 'Jersey City', 'NJ', '07302', '555-0102');
INSERT INTO employee_details (emp_id, address_line1, city, state, zip_code, phone_number) VALUES (3, '789 Pine Rd', 'Brooklyn', 'NY', '11201', '555-0103');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employee_details ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(255);
ALTER TABLE departments RENAME COLUMN location TO office_building;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_tasks RENAME COLUMN due_date TO target_date;
ALTER TABLE project_assignments RENAME COLUMN role TO job_function;