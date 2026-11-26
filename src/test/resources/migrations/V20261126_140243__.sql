DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    budget INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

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

GRANT employee_role TO service_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 150000);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Austin', 300000);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Research', 'Seattle', 600000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 90000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (104, 'Bob', 'Wilson', 'bob.wilson@corp.com', '2022-07-12', 3, 70000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2023-02-28', 4, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, budget) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 100000);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, budget) VALUES (2, 'Brand Overhaul', '2024-02-01', '2024-06-01', 2, 50000);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, budget) VALUES (3, 'Recruitment Drive', '2024-03-01', '2024-09-01', 3, 20000);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, status) VALUES (1, 1, 'Analyze legacy architecture', 1, '2024-02-01', 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, status) VALUES (2, 1, 'Select cloud provider', 1, '2024-03-01', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, status) VALUES (3, 2, 'Design new logos', 2, '2024-04-01', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, status) VALUES (4, 3, 'Post job listings', 3, '2024-03-15', 'Completed');

INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, hours_allocated) VALUES (1, 101, 1, '2024-01-10', 40);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, hours_allocated) VALUES (2, 103, 2, '2024-02-15', 80);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, hours_allocated) VALUES (3, 102, 3, '2024-03-05', 60);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assigned_date, hours_allocated) VALUES (4, 104, 4, '2024-03-01', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET NOT NULL;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN driving_license VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN quality_rating INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_off_taken INTEGER;