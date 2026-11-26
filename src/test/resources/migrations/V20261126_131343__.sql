DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'employed'
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    budget_allocation INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES project_details(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_details TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000, 'US-NY');
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 200000, 'US-CA');
INSERT INTO departments (name, budget, location_code) VALUES ('HR', 100000, 'UK-LDN');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 150000, 'US-TX');
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 300000, 'DE-BER');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-06-10', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Norton', 'ed@company.com', 4, '2023-01-01', 70000);

INSERT INTO project_details (project_name, description, deadline, priority, budget_allocation) VALUES ('Cloud Migration', 'Migrate servers to AWS', '2024-12-31', 1, 100000);
INSERT INTO project_details (project_name, description, deadline, priority, budget_allocation) VALUES ('Web Redesign', 'Update company website', '2024-06-30', 2, 50000);
INSERT INTO project_details (project_name, description, deadline, priority, budget_allocation) VALUES ('AI Bot', 'Implement customer support bot', '2025-01-15', 1, 200000);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_details ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN user_performed VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_details ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE project_details RENAME COLUMN description TO details;
ALTER TABLE project_assignments RENAME COLUMN role TO job_role;
ALTER TABLE audit_logs RENAME COLUMN log_id TO id;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_details ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_details ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN given_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN family_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_details ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;