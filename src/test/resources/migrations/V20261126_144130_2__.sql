DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated INTEGER,
    role_name VARCHAR(100)
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT ALL PRIVILEGES ON TABLE projects TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'San Francisco');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 100000.00, 'Chicago');
INSERT INTO departments (dept_name, budget, location) VALUES ('Sales', 300000.00, 'London');
INSERT INTO departments (dept_name, budget, location) VALUES ('Research', 450000.00, 'Berlin');

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Emily', 'Davis', 'emily.davis@corp.com', 68000, 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Michael', 'Wilson', 'michael.wilson@corp.com', 95000, 5);

INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Alpha Upgrade', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Global Launch', '2023-03-15', 2);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('AI Integration', '2023-06-01', 5);

INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Database Migration', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (2, 'Ad Campaign', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (3, 'Model Training', 1);

INSERT INTO project_assignments (emp_id, task_id, hours_allocated, role_name) VALUES (1, 1, 40, 'Lead Developer');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated, role_name) VALUES (2, 2, 20, 'Technical Writer');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated, role_name) VALUES (3, 3, 50, 'Marketing Specialist');
INSERT INTO project_assignments (emp_id, task_id, hours_allocated, role_name) VALUES (5, 4, 100, 'Lead Researcher');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'Planning';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees RENAME COLUMN status TO employment_status;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_impact NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255)