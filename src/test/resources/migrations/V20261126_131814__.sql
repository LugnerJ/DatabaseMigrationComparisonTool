DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    last_maintenance DATE
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    role_description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO system_analyst;
GRANT SELECT ON employees TO system_analyst;
GRANT SELECT ON projects TO system_analyst;
GRANT SELECT ON project_tasks TO system_analyst;
GRANT SELECT ON department_resources TO system_analyst;
GRANT SELECT ON employee_performance TO system_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 70000.00, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000.00, 3);
INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'High', 103);
INSERT INTO project_tasks VALUES (1001, 1, 'Analyze existing schema', 101, 'Completed', '2023-02-01');
INSERT INTO project_tasks VALUES (1002, 1, 'Write migration scripts', 102, 'In Progress', '2023-03-01');
INSERT INTO department_resources VALUES (5001, 1, 'Server Rack A', 5, '2023-01-10');
INSERT INTO department_resources VALUES (5002, 1, 'Workstation High-End', 20, '2023-02-15');
INSERT INTO employee_performance VALUES (9001, 101, '2023-06-30', 5, 'Excellent documentation.');
INSERT INTO employee_performance VALUES (9002, 102, '2023-06-30', 4, 'Good technical proficiency.');
INSERT INTO project_assignments VALUES (8001, 1, 101, 120, 'Lead Architect');
INSERT INTO project_assignments VALUES (8002, 1, 102, 160, 'Migration Specialist');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE department_resources ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE department_resources ALTER COLUMN resource_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employee_performance ALTER COLUMN comments SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN priority SET DATA TYPE VARCHAR(30);
ALTER TABLE project_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE department_resources ALTER COLUMN manufacturer SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE employee_performance ADD COLUMN peer_review_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;