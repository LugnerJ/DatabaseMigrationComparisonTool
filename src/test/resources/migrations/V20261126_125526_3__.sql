DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT,
    internal_code VARCHAR(50),
    headcount INTEGER DEFAULT 0
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    role_level INTEGER,
    phone_number VARCHAR(20),
    office_address TEXT,
    skills TEXT[],
    is_contractor BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_name VARCHAR(255) NOT NULL,
    assignment_date DATE DEFAULT CURRENT_DATE,
    completion_date DATE,
    hours_allocated INTEGER,
    priority_level VARCHAR(50),
    budget_impact NUMERIC(15, 2),
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100),
    details TEXT,
    severity_level INTEGER,
    source_ip VARCHAR(45)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON logs TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS regional_office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS risk_score INTEGER DEFAULT 0;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS certification_list TEXT[];
ALTER TABLE employees ADD COLUMN IF NOT EXISTS remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS milestone_description TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS stakeholder_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_requirement_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS status_update_frequency VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);

ALTER TABLE logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN IF NOT EXISTS error_code VARCHAR(20);
ALTER TABLE logs ADD COLUMN IF NOT EXISTS environment_name VARCHAR(50);

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 5000000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 1000000.00, 'Chicago', 'HR-001');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 82000.00);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (1, 'Cloud Migration', 400);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (2, 'Policy Update', 120);
INSERT INTO logs (event_type, actor, severity_level) VALUES ('USER_LOGIN', 'admin', 1);
INSERT INTO logs (event_type, actor, severity_level) VALUES ('DB_MIGRATION', 'system', 0);
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 2500000.00, 'San Francisco', 'FIN-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 3000000.00, 'Austin', 'MKT-001');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, 110000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.w@corp.com', 4, 75000.00);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (3, 'Tax Audit', 200);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (4, 'Brand Launch', 300);
INSERT INTO logs (event_type, actor, severity_level) VALUES ('RECORD_INSERT', 'manager_user', 1);
INSERT INTO logs (event_type, actor, severity_level) VALUES ('RECORD_UPDATE', 'manager_user', 2);
UPDATE departments SET headcount = 1 WHERE name = 'Engineering';
UPDATE departments SET headcount = 1 WHERE name = 'Human Resources';
UPDATE departments SET headcount = 1 WHERE name = 'Finance';
UPDATE departments SET headcount = 1 WHERE name = 'Marketing';
UPDATE employees SET skills = ARRAY['SQL', 'Python'] WHERE first_name = 'John';
UPDATE employees SET skills = ARRAY['Compliance', 'Training'] WHERE first_name = 'Jane';
UPDATE employees SET skills = ARRAY['Accounting', 'Reporting'] WHERE first_name = 'Alice';
UPDATE employees SET skills = ARRAY['Design', 'Social Media'] WHERE first_name = 'Bob';
UPDATE project_assignments SET priority_level = 'HIGH' WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET priority_level = 'MEDIUM' WHERE project_name = 'Policy Update';
UPDATE project_assignments SET priority_level = 'HIGH' WHERE project_name = 'Tax Audit';
UPDATE project_assignments SET priority_level = 'LOW' WHERE project_name = 'Brand Launch'