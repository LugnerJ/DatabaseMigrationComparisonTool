DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    metadata_info TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    project_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    task_status VARCHAR(50),
    estimated_hours INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation, is_active) VALUES (1, 'Engineering', 'Building A', 500000.00, TRUE);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, is_active) VALUES (2, 'Human Resources', 'Building B', 150000.00, TRUE);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, is_active) VALUES (3, 'Marketing', 'Building C', 250000.00, TRUE);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 85000, 1, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com', '2019-03-22', 70000, 1, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) VALUES (103, 'Charlie', 'Davis', 'charlie.davis@example.com', '2021-06-01', 65000, 3, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (501, 'Brand Refresh', '2023-02-01', '2023-08-01', 3, 2);

INSERT INTO project_members (member_id, project_id, employee_id, role_title) VALUES (1001, 500, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, employee_id, role_title) VALUES (1002, 500, 102, 'DevOps Engineer');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_employee_id, deadline, task_status, estimated_hours) VALUES (9001, 500, 'Setup Environment', 102, '2023-02-15', 'Completed', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_employee_id, deadline, task_status, estimated_hours) VALUES (9002, 500, 'Data Migration', 101, '2023-05-20', 'In Progress', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER REFERENCES employees(employee_id);

UPDATE employees SET status = 'Active' WHERE salary > 50000;
UPDATE projects SET is_archived = TRUE WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET task_status = 'Pending' WHERE deadline > CURRENT_DATE;
UPDATE departments SET internal_code = 'ENG' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR' WHERE department_id = 2;
UPDATE departments SET internal_code = 'MKT' WHERE department_id = 3;
UPDATE employees SET middle_name = 'J' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'A' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'L' WHERE employee_id = 103;
UPDATE project_tasks SET priority_score = 10 WHERE project_id = 500;
UPDATE project_tasks SET priority_score = 5 WHERE project_id = 501;
UPDATE projects SET owner_id = 101 WHERE project_id = 500;
UPDATE projects SET owner_id = 103 WHERE project_id = 501;
UPDATE departments SET head_manager_id = 101 WHERE department_id = 1;
UPDATE departments SET head_manager_id = 103 WHERE department_id = 3;
UPDATE project_members SET hours_allocated = 100 WHERE project_id = 500;
UPDATE project_members SET hours_allocated = 50 WHERE project_id = 501;
UPDATE employees SET home_address = '123 Maple St' WHERE employee_id = 101;
UPDATE employees SET home_address = '456 Oak Ave' WHERE employee_id = 102;
UPDATE employees SET home_address = '789 Pine Rd' WHERE employee_id = 103;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;