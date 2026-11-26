DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;

CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    manager_id INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    owner_id INTEGER REFERENCES employees(emp_id),
    project_type VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    home_address TEXT,
    bio TEXT,
    skills TEXT[]
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    last_serviced DATE,
    is_functional BOOLEAN
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    assigned_date TIMESTAMP,
    deadline TIMESTAMP,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    assigned_role VARCHAR(50)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN weight_factor NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN approval_required BOOLEAN;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user_01;

GRANT SELECT ON departments TO application_user_02;
GRANT SELECT ON employees TO application_user_02;
GRANT SELECT ON projects TO application_user_02;
GRANT SELECT ON project_milestones TO application_user_02;
GRANT SELECT ON employee_details TO application_user_02;
GRANT SELECT ON department_resources TO application_user_02;
GRANT SELECT ON employee_tasks TO application_user_02;
GRANT SELECT ON project_assignments TO application_user_02;

INSERT INTO departments (dept_id, dept_name, budget, location, established_date, department_head, is_active, office_floor, region) VALUES (1, 'Engineering', 5000000.00, 'Building A', '2020-01-01', 'Alice Smith', TRUE, 2, 'North');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_title, manager_id, status, middle_name, social_security_num) VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2021-05-15', 95000, 1, 'Senior Engineer', NULL, 'Active', 'Q', '123-45-678');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, budget_allocated, owner_id, project_type, internal_code, stakeholder_contact) VALUES (500, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 200000.00, 101, 'Infrastructure', 'MA-001', 'Jane Stakeholder');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, is_completed, completion_notes, weight_factor) VALUES (1001, 500, 'Requirement Gathering', '2023-02-01', TRUE, 'All requirements captured.', 0.20);
INSERT INTO employee_details (detail_id, emp_id, emergency_contact_name, emergency_contact_phone, home_address, bio, skills) VALUES (1, 101, 'Jane Doe', '555-0199', '123 Main St', 'Expert developer.', ARRAY['Java', 'SQL', 'Python']);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, last_serviced, is_functional, serial_number) VALUES (2001, 1, 'Server Rack A', 1, '2023-01-10', TRUE, 'SR-999-X');
INSERT INTO employee_tasks (task_id, emp_id, task_description, assigned_date, deadline, priority_level, approval_required) VALUES (5001, 101, 'Refactor Database Schema', '2023-06-01', '2023-06-30', 2, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, hours_allocated, assigned_role) VALUES (9001, 500, 101, 160, 'Lead Architect');