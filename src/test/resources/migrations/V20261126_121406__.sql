DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code CHAR(5)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary DECIMAL(12,2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    budget DECIMAL(15,2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    priority INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    hours_allocated DECIMAL(6,2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'US-01', 1001);
INSERT INTO departments VALUES (2, 'Design', 'US-02', 1002);
INSERT INTO departments VALUES (3, 'Management', 'US-03', 1003);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000.00, '555-0101', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 2, 85000.00, '555-0102', TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 3, 120000.00, '555-0103', TRUE);

INSERT INTO projects VALUES (501, 'Cloud Migration', 500000.00, '2023-01-01', '2024-01-01', 103, 75, 'Infrastructure');
INSERT INTO projects VALUES (502, 'UI Overhaul', 250000.00, '2023-06-01', '2023-12-31', 103, 40, 'Design');

INSERT INTO tasks VALUES (1001, 501, 'Database Schema Setup', 'COMPLETED', 1, '2023-02-01', 5);
INSERT INTO tasks VALUES (1002, 501, 'Load Balancer Config', 'IN_PROGRESS', 2, '2023-05-01', 8);
INSERT INTO tasks VALUES (1003, 502, 'Wireframe Review', 'PENDING', 3, '2023-07-01', 3);

INSERT INTO project_assignments VALUES (9001, 101, 501, 'Lead Developer', 40.00);
INSERT INTO project_assignments VALUES (9002, 102, 502, 'UI Specialist', 30.00);

-- Extending table schemas further
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(8,2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_code INTEGER;

-- Updating data rows
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget = budget * 1.10 WHERE category = 'Infrastructure';
UPDATE tasks SET status = 'IN_PROGRESS' WHERE status = 'PENDING' AND due_date < '2024-01-01';
UPDATE project_assignments SET hours_allocated = 50.00 WHERE role_name = 'Lead Developer';
UPDATE departments SET department_name = 'Cloud Engineering' WHERE department_id = 1;

-- Finalizing structural modifications
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(10);

-- Ensuring constraints were not violated and data integrity
UPDATE employees SET active_status = TRUE WHERE termination_date IS NULL;
UPDATE projects SET internal_code = 'PROJ-501' WHERE project_id = 501;
UPDATE projects SET internal_code = 'PROJ-502' WHERE project_id = 502;
UPDATE tasks SET archived = FALSE WHERE status = 'COMPLETED';
UPDATE tasks SET archived = TRUE WHERE status = 'CANCELLED';

-- Additional complex data management
INSERT INTO departments (department_id, department_name, location_code, budget_center_id) VALUES (4, 'Human Resources', 'US-04', 1004);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, active_status) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-05-10', 4, 90000.00, TRUE);

-- Final cleanup for structural readiness
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_token VARCHAR(64);
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_director VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;