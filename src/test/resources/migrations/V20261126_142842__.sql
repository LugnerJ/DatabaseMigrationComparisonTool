DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS dev_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(20),
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(50),
    hours_allocated INTEGER,
    assigned_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Research', 'Building B', 750000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Marketing', 'Building A', 300000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Operations', 'Building B', 450000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-10', 1, 5, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2019-05-15', 1, 4, 'Lead Engineer');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2021-02-20', 2, 6, 'Scientist');
INSERT INTO employees VALUES (104, 'Bob', 'Davis', 'bdavis@corp.com', '2022-03-01', 3, 3, 'HR Specialist');
INSERT INTO employees VALUES (105, 'Charlie', 'Wilson', 'cwilson@corp.com', '2020-11-12', 4, 4, 'Marketing Lead');

INSERT INTO projects VALUES (1001, 'Core Migration', '2023-01-01', '2024-01-01', 1, 1, 100000.00);
INSERT INTO projects VALUES (1002, 'Data Discovery', '2023-06-01', '2024-06-01', 2, 2, 250000.00);
INSERT INTO projects VALUES (1003, 'HR Portal', '2023-09-01', '2024-09-01', 3, 3, 50000.00);
INSERT INTO projects VALUES (1004, 'Brand Refresh', '2023-10-01', '2024-10-01', 4, 2, 75000.00);
INSERT INTO projects VALUES (1005, 'Supply Chain Optimization', '2023-11-01', '2025-01-01', 5, 1, 200000.00);

GRANT SELECT ON departments, employees, projects, project_tasks, project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT USAGE ON SCHEMA public TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN is_confidential SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN status_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN status_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);
ALTER TABLE departments ADD COLUMN tags VARCHAR(200);
ALTER TABLE employees ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN tags VARCHAR(200);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN region_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN region_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN region_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN archived BOOLEAN DEFAULT FALSE;