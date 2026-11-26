DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER,
    priority_level VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(completion_percentage, notes) ON project_tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'San Francisco', 200000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2022-01-10', 95000, 'Lead Engineer', '555-0101', '123 Tech Way', 'New York', '10001', 'USA', 'active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-02-15', 85000, 'Developer', '555-0102', '456 Code Ave', 'New York', '10001', 'USA', 'active');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2023-03-01', 75000, 'UI Designer', '555-0103', '789 Design Blvd', 'San Francisco', '94105', 'USA', 'active');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 150000, 101, 'in-progress', 'Migrating legacy systems to cloud.');
INSERT INTO projects VALUES (2, 'Mobile App', '2023-06-01', '2024-06-01', 2, 80000, 101, 'planned', 'New customer mobile application.');

INSERT INTO project_tasks VALUES (1001, 1, 'Database Schema Setup', 102, '2023-02-01', 100, 'high', 'Completed migration to Postgres.');
INSERT INTO project_tasks VALUES (1002, 1, 'API Development', 102, '2023-05-01', 50, 'medium', 'In progress.');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Project Manager', 500, '2023-01-01', TRUE);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Full Stack Dev', 1000, '2023-01-01', FALSE);
INSERT INTO project_assignments VALUES (3, 2, 103, 'Designer', 600, '2023-06-01', FALSE);

INSERT INTO departments (dept_id, dept_name, location_city, budget) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@corp.com', 3, '2023-04-15', 60000, 'HR Assistant');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage, priority_level) VALUES (1003, 2, 'UI Prototyping', 103, '2023-07-01', 10, 'medium');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, hours_allocated, start_date) VALUES (4, 2, 102, 'Frontend Support', 200, '2023-06-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_owner INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential_data_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN encryption_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER DEFAULT 1;