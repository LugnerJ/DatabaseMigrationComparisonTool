DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS auditor_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    role_description TEXT
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    purchase_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(20),
    table_name VARCHAR(50),
    affected_id INTEGER,
    changed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22', 70000.00, 'Sales Rep');
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bob.j@corp.com', 1, '2021-06-10', 95000.00, 'Architect');

INSERT INTO project_assignments VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Lead');
INSERT INTO project_assignments VALUES (2, 103, 'AI Integration', '2023-02-01', '2024-02-01', 'Developer');

INSERT INTO employee_performance VALUES (1, 101, '2023-12-01', 5, 'Excellent performance', 'Manager A');
INSERT INTO employee_performance VALUES (2, 102, '2023-12-05', 4, 'Good work', 'Manager B');

INSERT INTO department_resources VALUES (1, 1, 'Server Rack', 5, '2023-01-10');
INSERT INTO department_resources VALUES (2, 2, 'Laptop', 20, '2023-02-15');

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON employee_performance TO auditor_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE departments ALTER COLUMN dept_name SET DEFAULT 'Unknown';
ALTER TABLE project_assignments ALTER COLUMN project_name SET DEFAULT 'TBD';
ALTER TABLE audit_logs ALTER COLUMN action_type SET DEFAULT 'INFO';
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN address VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE department_resources ADD COLUMN vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_attainment_percent NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN lifecycle_years INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_transfer_date DATE;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_hours INTEGER;
ALTER TABLE department_resources ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN last_audit_date DATE;