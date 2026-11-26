DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_budgets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_budgets (
    budget_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    allocated_amount INTEGER,
    currency_code VARCHAR(3),
    fiscal_year INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority_level INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_budgets TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_budgets TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 92000, 'Lead Engineer');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'b.brown@company.com', 2, '2019-11-10', 60000, 'Marketing Specialist');

INSERT INTO projects VALUES (501, 'Cloud Migration', 'Active', '2023-01-01', '2024-01-01', 102);
INSERT INTO projects VALUES (502, 'Brand Overhaul', 'Planned', '2023-06-01', '2023-12-31', 103);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_budgets ADD COLUMN region VARCHAR(50);
ALTER TABLE project_budgets ADD COLUMN tax_deductible BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employee_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20)