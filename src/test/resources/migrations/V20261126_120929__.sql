DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_evaluations;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE employee_evaluations (
    eval_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    score INTEGER,
    comments TEXT,
    evaluator_name VARCHAR(100),
    evaluation_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    project_id INTEGER,
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (project_id, emp_id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON employee_evaluations TO manager_role;
GRANT SELECT ON audit_logs TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Building B', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building D', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Building E', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 90000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-20', 70000, 'Sales Rep');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-05-01', 75000, 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (105, 'Edward', 'Norton', 'ed@company.com', 4, '2023-02-10', 65000, 'Designer');

INSERT INTO employee_evaluations (eval_id, emp_id, score, comments, evaluator_name, evaluation_date) VALUES (1, 101, 5, 'Exceptional performance', 'Manager A', '2023-12-01');
INSERT INTO employee_evaluations (eval_id, emp_id, score, comments, evaluator_name, evaluation_date) VALUES (2, 102, 4, 'Solid contributions', 'Manager A', '2023-12-01');
INSERT INTO employee_evaluations (eval_id, emp_id, score, comments, evaluator_name, evaluation_date) VALUES (3, 103, 3, 'Meeting targets', 'Manager B', '2023-12-05');
INSERT INTO employee_evaluations (eval_id, emp_id, score, comments, evaluator_name, evaluation_date) VALUES (4, 104, 5, 'Great work', 'Manager C', '2023-12-10');
INSERT INTO employee_evaluations (eval_id, emp_id, score, comments, evaluator_name, evaluation_date) VALUES (5, 105, 4, 'Good design output', 'Manager D', '2023-12-15');

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (5001, 101, 'Lead Backend', 120, '2024-01-01', '2024-06-30');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (5001, 102, 'Support Backend', 80, '2024-01-01', '2024-06-30');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (5002, 103, 'Lead Sales', 40, '2024-02-01', '2024-03-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (5003, 105, 'Creative Lead', 200, '2024-01-15', '2024-12-31');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (5004, 104, 'Recruitment Strategy', 60, '2024-03-01', '2024-05-01');

INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added new employee 101');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added new employee 102');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added new employee 103');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added new employee 104');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added new employee 105');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

-- Finalizing infrastructure
COMMENT ON TABLE employees IS 'Table storing core employee contact and role info';
COMMENT ON TABLE departments IS 'Table defining business units and hierarchy';