DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_metadata (
    key_name VARCHAR(100) PRIMARY KEY,
    key_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 'Lead Architect');
INSERT INTO projects (project_id, department_id, project_name, start_date, end_date, status, priority, budget_allocated, description) VALUES (101, 1, 'Migration Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 50000.00, 'Large scale DB migration');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1001, 101, 'Define Schema', 1, '2023-02-01', TRUE, 40.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1002, 101, 'Data Mapping', 2, '2023-03-01', FALSE, 80.0);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (5001, 101, 1, 'Primary Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (5002, 101, 2, 'Technical Architect');
INSERT INTO company_metadata (key_name, key_value) VALUES ('VERSION', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('ENV', 'PRODUCTION');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN engagement_percentage INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 101;
UPDATE project_tasks SET priority_label = 'High', difficulty_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'Medium', difficulty_score = 8 WHERE task_id = 1002;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;

CREATE TABLE department_stats (
    stat_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    average_salary NUMERIC(12, 2),
    headcount INTEGER,
    calculated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    severity VARCHAR(10),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payroll_records (
    payroll_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    base_pay NUMERIC(12, 2),
    bonus_pay NUMERIC(12, 2),
    tax_withheld NUMERIC(12, 2),
    pay_date DATE
);

CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    resource_type VARCHAR(50),
    allocation_amount NUMERIC(10, 2),
    valid_until DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    completion_date DATE,
    is_achieved BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON department_stats TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON payroll_records TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON resource_allocations TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;