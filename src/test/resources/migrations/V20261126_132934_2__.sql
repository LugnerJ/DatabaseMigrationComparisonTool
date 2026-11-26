DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS db_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE db_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user;
GRANT analyst_role TO db_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_id INTEGER,
    performed_by VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments, employees, employee_profiles, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, project_assignments TO analyst_role;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'LON');
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'SFO');
INSERT INTO departments VALUES (4, 'Sales', 300000.00, 'PAR');
INSERT INTO departments VALUES (5, 'Operations', 400000.00, 'TOK');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'ACTIVE');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-05-20', 1, 'ACTIVE');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 2, 'ACTIVE');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2018-07-22', 2, 'ACTIVE');
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2022-09-01', 3, 'ACTIVE');

INSERT INTO employee_profiles VALUES (1, 101, 'Senior Backend Developer', ARRAY['Java', 'SQL', 'Python'], 10, CURRENT_TIMESTAMP);
INSERT INTO employee_profiles VALUES (2, 102, 'Frontend Specialist', ARRAY['React', 'TypeScript'], 5, CURRENT_TIMESTAMP);
INSERT INTO employee_profiles VALUES (3, 103, 'Marketing Manager', ARRAY['SEO', 'Analytics'], 7, CURRENT_TIMESTAMP);
INSERT INTO employee_profiles VALUES (4, 104, 'Creative Director', ARRAY['Adobe', 'Design'], 12, CURRENT_TIMESTAMP);
INSERT INTO employee_profiles VALUES (5, 105, 'HR Coordinator', ARRAY['Communication', 'Excel'], 3, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (101, 'Database Migration', '2023-01-01', '2023-12-31', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (102, 'Cloud Transition', '2023-02-01', '2023-11-30', 80);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (103, 'Brand Launch', '2023-03-15', '2023-09-15', 50);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (104, 'Website Redesign', '2023-04-01', '2023-10-01', 100);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (105, 'Recruitment Drive', '2023-05-01', '2023-06-01', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;

UPDATE departments SET manager_name = 'John Doe' WHERE dept_id = 1;
UPDATE departments SET manager_name = 'Jane Doe' WHERE dept_id = 2;
UPDATE departments SET manager_name = 'Tim Cook' WHERE dept_id = 3;
UPDATE departments SET manager_name = 'Satya Nadella' WHERE dept_id = 4;
UPDATE departments SET manager_name = 'Sundar Pichai' WHERE dept_id = 5;

UPDATE project_assignments SET priority_level = 1 WHERE project_name = 'Database Migration';
UPDATE project_assignments SET priority_level = 2 WHERE project_name = 'Cloud Transition';
UPDATE project_assignments SET priority_level = 3 WHERE project_name = 'Brand Launch';
UPDATE project_assignments SET priority_level = 1 WHERE project_name = 'Website Redesign';
UPDATE project_assignments SET priority_level = 4 WHERE project_name = 'Recruitment Drive';

INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('INSERT', 101, 'admin', 'Inserted new employee', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('INSERT', 102, 'admin', 'Inserted new employee', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('INSERT', 103, 'admin', 'Inserted new employee', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('INSERT', 104, 'admin', 'Inserted new employee', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('INSERT', 105, 'admin', 'Inserted new employee', 200);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN event_type SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('UPDATE', 1, 'admin', 'Updated department manager', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('UPDATE', 2, 'admin', 'Updated department manager', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('UPDATE', 3, 'admin', 'Updated department manager', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('UPDATE', 4, 'admin', 'Updated department manager', 200);
INSERT INTO audit_logs (event_type, entity_id, performed_by, details, status_code) VALUES ('UPDATE', 5, 'admin', 'Updated department manager', 200);

ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'ACTIVE';
ALTER TABLE employee_profiles ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ALTER COLUMN execution_time SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN internal_rating INTEGER DEFAULT 5;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10) DEFAULT 'INFO';

UPDATE employees SET active_flag = TRUE WHERE status = 'ACTIVE';
UPDATE project_assignments SET is_active = TRUE WHERE end_date > '2023-01-01';
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id IN (1, 2);
UPDATE employee_profiles SET internal_rating = 10 WHERE years_experience > 5;
UPDATE audit_logs SET severity_level = 'WARNING' WHERE status_code >= 400;

ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE project_assignments RENAME COLUMN project_name TO task_reference;
ALTER TABLE audit_logs RENAME COLUMN event_type TO log_category;

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE departments RENAME TO organizational_units;
ALTER TABLE employee_profiles RENAME TO professional_details;
ALTER TABLE project_assignments RENAME TO work_tracking;
ALTER TABLE audit_logs RENAME TO system_journal;