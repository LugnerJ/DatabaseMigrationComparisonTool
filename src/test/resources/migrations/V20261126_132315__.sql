DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(10)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'HR', 150000.00, 'London');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Marketing', 250000.00, 'Tokyo');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Sales', 300000.00, 'Berlin');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Research', 600000.00, 'Paris');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 72000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Davis', 'david@company.com', 3, '2022-07-19', 78000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 5, '2023-02-10', 95000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 1, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (2, 'AI Research', '2024-02-01', '2025-02-01', 105, 2, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (3, 'HR Portal', '2024-03-01', '2024-09-01', 103, 3, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (4, 'Market Outreach', '2024-04-01', '2024-08-01', 104, 2, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status) VALUES (5, 'Network Upgrade', '2024-05-01', '2024-11-01', 102, 1, 'Active');

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_priority) VALUES (1, 1, 'Setup Database', 101, '2024-02-01', 40, 35, 'High');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_priority) VALUES (2, 1, 'API Development', 102, '2024-03-01', 80, 75, 'High');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_priority) VALUES (3, 2, 'Data Cleaning', 105, '2024-04-01', 120, 110, 'Medium');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_priority) VALUES (4, 3, 'UI Design', 103, '2024-05-01', 60, 50, 'Low');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_priority) VALUES (5, 4, 'Social Media Campaign', 104, '2024-06-01', 30, 25, 'Medium');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assignment_date) VALUES (1, 1, 101, 'Lead', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assignment_date) VALUES (2, 1, 102, 'Developer', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assignment_date) VALUES (3, 2, 105, 'Researcher', '2024-02-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assignment_date) VALUES (4, 3, 103, 'Manager', '2024-03-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assignment_date) VALUES (5, 4, 104, 'Consultant', '2024-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);

UPDATE employees SET phone_number = '555-0101', address = '123 Main St', emergency_contact = 'Jane Smith', personal_email = 'alice.p@email.com', bank_account = 'US12345' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave', emergency_contact = 'Mark Johnson', personal_email = 'bob.j@email.com', bank_account = 'US67890' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd', emergency_contact = 'Sarah Brown', personal_email = 'charlie.b@email.com', bank_account = 'US11223' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St', emergency_contact = 'Tom Davis', personal_email = 'david.d@email.com', bank_account = 'US44556' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch Ln', emergency_contact = 'Ann Evans', personal_email = 'eve.e@email.com', bank_account = 'US77889' WHERE emp_id = 105;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER DEFAULT 30;

UPDATE projects SET progress_percentage = 50, budget_limit = 100000.00, category = 'IT', documentation_link = 'https://docs.cloud.internal', review_cycle_days = 15 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 20, budget_limit = 200000.00, category = 'AI', documentation_link = 'https://docs.ai.internal', review_cycle_days = 30 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 10, budget_limit = 50000.00, category = 'HR', documentation_link = 'https://docs.hr.internal', review_cycle_days = 60 WHERE project_id = 3;
UPDATE projects SET progress_percentage = 30, budget_limit = 75000.00, category = 'MKT', documentation_link = 'https://docs.mkt.internal', review_cycle_days = 30 WHERE project_id = 4;
UPDATE projects SET progress_percentage = 40, budget_limit = 120000.00, category = 'IT', documentation_link = 'https://docs.net.internal', review_cycle_days = 15 WHERE project_id = 5;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;

UPDATE departments SET internal_code = 'ENG01', parent_dept_id = NULL, division_head = 'John Executive', is_remote = FALSE, office_capacity = 50 WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01', parent_dept_id = NULL, division_head = 'Jane Director', is_remote = TRUE, office_capacity = 20 WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT01', parent_dept_id = NULL, division_head = 'Bill Lead', is_remote = FALSE, office_capacity = 30 WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL01', parent_dept_id = NULL, division_head = 'Chris Head', is_remote = FALSE, office_capacity = 40 WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RES01', parent_dept_id = NULL, division_head = 'Dr. Science', is_remote = TRUE, office_capacity = 10 WHERE dept_id = 5;