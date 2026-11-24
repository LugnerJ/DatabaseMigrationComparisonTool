DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    report_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewed_by VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Engineering', 'ENG', 'Floor 1');
INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Human Resources', 'HR', 'Floor 2');
INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Finance', 'FIN', 'Floor 3');

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-10', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-15', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-22', 3, 90000.00);

INSERT INTO projects (proj_name, budget, start_date, end_date, status) VALUES ('Cloud Migration', 500000.00, '2023-01-01', '2024-01-01', 'Active');
INSERT INTO projects (proj_name, budget, start_date, end_date, status) VALUES ('HR Portal Update', 150000.00, '2023-06-01', '2023-12-31', 'Planning');
INSERT INTO projects (proj_name, budget, start_date, end_date, status) VALUES ('Audit Compliance', 200000.00, '2023-02-01', '2023-08-01', 'Completed');

INSERT INTO project_assignments (emp_id, proj_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, proj_id, role_description) VALUES (2, 2, 'Project Manager');
INSERT INTO project_assignments (emp_id, proj_id, role_description) VALUES (3, 3, 'Financial Auditor');

INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewed_by) VALUES (1, '2023-12-15', 5, 'Excellent technical delivery.', 'Manager A');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewed_by) VALUES (2, '2023-12-16', 4, 'Very organized.', 'Manager B');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewed_by) VALUES (3, '2023-12-17', 5, 'Exceptional attention to detail.', 'Manager C');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_name, dept_code, office_location) VALUES ('Marketing', 'MKT', 'Floor 4');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', '2022-02-10', 4, 60000.00);
INSERT INTO projects (proj_name, budget, start_date, end_date, status) VALUES ('New Branding', 300000.00, '2024-02-01', '2024-12-01', 'Initiated');
INSERT INTO project_assignments (emp_id, proj_id, role_description) VALUES (4, 4, 'Marketing Specialist');
INSERT INTO employee_performance (emp_id, review_date, rating, comments, reviewed_by) VALUES (4, '2024-01-05', 3, 'Solid performance.', 'Manager D');

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employee_performance ALTER COLUMN rating SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_primary_project SET DEFAULT FALSE;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('employee_performance', 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_change', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_change', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_change', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_change', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_change', 'ALTER', 'admin');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE departments SET dept_name = 'Cloud Infrastructure' WHERE dept_id = 1;
UPDATE employee_performance SET rating = 5 WHERE rating = 4;
UPDATE project_assignments SET is_primary_project = TRUE WHERE role_description LIKE '%Lead%';

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('bulk_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('bulk_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('bulk_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('bulk_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('bulk_update', 'UPDATE', 'admin');

ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_extension', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_extension', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_extension', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_extension', 'ALTER', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('schema_extension', 'ALTER', 'admin');

UPDATE employees SET city = 'New York' WHERE emp_id = 1;
UPDATE employees SET city = 'San Francisco' WHERE emp_id = 2;
UPDATE employees SET city = 'Chicago' WHERE emp_id = 3;
UPDATE employees SET city = 'Austin' WHERE emp_id = 4;
UPDATE projects SET sponsor_name = 'Executive Board' WHERE proj_id = 1;

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('final_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('final_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('final_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('final_update', 'UPDATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('final_update', 'UPDATE', 'admin')