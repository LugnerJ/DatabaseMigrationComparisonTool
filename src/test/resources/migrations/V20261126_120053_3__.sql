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
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_metadata (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON company_metadata TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 2500000.00);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Bob', 'Johnson', 'bob.johnson@corp.com', '2021-03-22', 88000.00, 'Active');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, status) VALUES (103, 3, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2019-11-05', 75000.00, 'Active');

INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority_level) VALUES (501, 'Migration V1', 1, '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, priority_level) VALUES (502, 'Brand Refresh', 3, '2024-02-01', '2024-06-01', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, completion_status) VALUES (9001, 501, 'Setup Database Schemas', 101, '2024-02-15', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, completion_status) VALUES (9002, 501, 'Refactor Legacy Code', 102, '2024-04-15', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, completion_status) VALUES (9003, 502, 'Create Marketing Materials', 103, '2024-03-01', FALSE);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1001, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1002, 501, 102, 'Senior Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name) VALUES (1003, 502, 103, 'Designer');

INSERT INTO company_metadata (meta_key, meta_value, last_updated) VALUES ('fiscal_year_start', 'January', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (meta_key, meta_value, last_updated) VALUES ('org_structure_version', '2.4.1', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (meta_key, meta_value, last_updated) VALUES ('remote_policy', 'Hybrid-Three-Days', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET project_manager_id = 101 WHERE project_id = 501;
UPDATE projects SET project_manager_id = 103 WHERE project_id = 502;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT-03' WHERE department_id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 9001;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 9002;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 9003;

UPDATE project_assignments SET is_primary_role = TRUE WHERE assignment_id = 1001;
UPDATE project_assignments SET is_primary_role = TRUE WHERE assignment_id = 1002;
UPDATE project_assignments SET is_primary_role = TRUE WHERE assignment_id = 1003;

INSERT INTO company_metadata (meta_key, meta_value, last_updated) VALUES ('schema_migration_status', 'SUCCESS', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (meta_key, meta_value, last_updated) VALUES ('migration_date', '2024-05-20', CURRENT_TIMESTAMP);