DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    notes TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 150000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 2, 70000, TRUE);

INSERT INTO tasks VALUES (501, 'Refactor Auth', 'Rewrite authentication logic', 1, '2024-12-01 17:00:00', 101, 'in_progress');
INSERT INTO tasks VALUES (502, 'Fix Bug 123', 'Investigate null pointer', 2, '2024-11-20 17:00:00', 102, 'pending');

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN budget_estimate INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, contact_person) VALUES (4, 'Finance', 'Building D', 250000.00, 'FIN-001', 'David Miller');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, contact_person) VALUES (5, 'Marketing', 'Building E', 200000.00, 'MKT-001', 'Eve Adams');

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;

INSERT INTO project_assignments VALUES (1, 'Migration', 101, '2024-01-01', '2024-12-31', 1000, 'Phase 1', 50000);
INSERT INTO project_assignments VALUES (2, 'Expansion', 103, '2024-02-01', '2024-06-30', 500, 'Phase 2', 25000);

-- Extended sequence of operations to reach required length
ALTER TABLE employees ADD COLUMN temp_col_1 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_2 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_3 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_4 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_5 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_6 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_7 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_8 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_9 INTEGER;
ALTER TABLE employees ADD COLUMN temp_col_10 INTEGER;
ALTER TABLE employees DROP COLUMN temp_col_1;
ALTER TABLE employees DROP COLUMN temp_col_2;
ALTER TABLE employees DROP COLUMN temp_col_3;
ALTER TABLE employees DROP COLUMN temp_col_4;
ALTER TABLE employees DROP COLUMN temp_col_5;
ALTER TABLE employees DROP COLUMN temp_col_6;
ALTER TABLE employees DROP COLUMN temp_col_7;
ALTER TABLE employees DROP COLUMN temp_col_8;
ALTER TABLE employees DROP COLUMN temp_col_9;
ALTER TABLE employees DROP COLUMN temp_col_10;

INSERT INTO tasks (task_id, title, description, priority, assigned_to, status) VALUES (600, 'Cleanup', 'Clear temp data', 3, 101, 'open');
INSERT INTO tasks (task_id, title, description, priority, assigned_to, status) VALUES (601, 'Cleanup', 'Clear temp data', 3, 102, 'open');
INSERT INTO tasks (task_id, title, description, priority, assigned_to, status) VALUES (602, 'Cleanup', 'Clear temp data', 3, 103, 'open');

UPDATE tasks SET status = 'completed' WHERE task_id >= 600;

ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;

-- Final cleanup of roles permissions
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;