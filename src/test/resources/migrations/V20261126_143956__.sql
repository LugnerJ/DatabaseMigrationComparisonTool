DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (2, 'Marketing', 'Munich', 250000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'Hans', 'Schmidt', 'hans@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Anna', 'Muller', 'anna@company.com', '2021-03-22', 75000, 2, 'Marketing Lead');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, department_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, department_id) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-30', 2, 2);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, deadline, status) VALUES (1001, 501, 'Setup Kubernetes Cluster', 101, '2023-05-01 17:00:00+02', 'IN_PROGRESS');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, deadline, status) VALUES (1002, 502, 'Design new logo', 102, '2023-08-15 12:00:00+02', 'PENDING');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_allocated) VALUES (1, 501, 101, 'Lead Architect', 400);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, hours_allocated) VALUES (2, 502, 102, 'Project Manager', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_spent NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date TIMESTAMP WITH TIME ZONE;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (3, 'HR', 'Hamburg', 100000.00, 'hr@company.com', 'DE-HH');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (4, 'Sales', 'Berlin', 300000.00, 'sales@company.com', 'DE-BE');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (5, 'IT Support', 'Munich', 150000.00, 'it@company.com', 'DE-BY');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (6, 'Logistics', 'Frankfurt', 400000.00, 'log@company.com', 'DE-HE');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (7, 'Research', 'Berlin', 600000.00, 'rd@company.com', 'DE-BE');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (8, 'Legal', 'Frankfurt', 200000.00, 'legal@company.com', 'DE-HE');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (9, 'Finance', 'Munich', 350000.00, 'finance@company.com', 'DE-BY');
INSERT INTO departments (department_id, department_name, location_city, budget_allocation, contact_email, region_code) VALUES (10, 'Operations', 'Hamburg', 550000.00, 'ops@company.com', 'DE-HH');