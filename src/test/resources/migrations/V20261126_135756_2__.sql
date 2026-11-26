DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    manager_id INT,
    budget NUMERIC(15, 2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INT,
    priority_level INT,
    status VARCHAR(50),
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description TEXT,
    joined_at DATE,
    hours_allocated INT,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    assigned_to INT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    CONSTRAINT fk_task_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_emp FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 65000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-10', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2019-11-20', 95000.00);
INSERT INTO departments (department_id, department_name, location_city, manager_id, budget) VALUES (101, 'Engineering', 'New York', 4, 500000.00);
INSERT INTO departments (department_id, department_name, location_city, manager_id, budget) VALUES (102, 'Marketing', 'Chicago', 1, 250000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (1, 'Apollo', '2023-01-01', '2023-12-31', 101, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (2, 'Hermes', '2023-02-01', '2023-06-30', 102, 2, 'Planning');
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT ALL PRIVILEGES ON employees TO migration_admin;
GRANT ALL PRIVILEGES ON departments TO migration_admin;
GRANT ALL PRIVILEGES ON projects TO migration_admin;
GRANT ALL PRIVILEGES ON project_members TO migration_admin;
GRANT ALL PRIVILEGES ON project_tasks TO migration_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE employees RENAME COLUMN office_room TO workstation_id;
UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Edward', 'Norton', 'edward@company.com', '2023-09-01', 55000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role_description, joined_at, hours_allocated) VALUES (1, 1, 1, 'Lead Developer', '2023-01-05', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1, 1, 'Setup DB', 1, '2023-02-01', 20);
UPDATE project_tasks SET actual_hours = 18 WHERE task_id = 1;
DELETE FROM project_members WHERE member_id = 1 AND project_id = 1 AND employee_id = 1;
INSERT INTO project_members (member_id, project_id, employee_id, role_description, joined_at, hours_allocated) VALUES (2, 1, 2, 'QA Engineer', '2023-01-06', 20);
UPDATE departments SET budget = budget + 50000 WHERE department_id = 101;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (6, 'Fiona', 'Gallagher', 'fiona@company.com', '2023-10-01', 60000.00);
UPDATE projects SET status = 'Completed' WHERE project_id = 2;
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (2, 2, 'Market Research', 2, '2023-05-01', 30);
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 2;
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (7, 'George', 'Miller', 'george@company.com', '2023-11-01', 70000.00);
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET workstation_id = 'A1' WHERE employee_id = 1;
UPDATE employees SET workstation_id = 'A2' WHERE employee_id = 2;
UPDATE employees SET workstation_id = 'B1' WHERE employee_id = 3;
UPDATE employees SET workstation_id = 'B2' WHERE employee_id = 4;
INSERT INTO project_members (member_id, project_id, employee_id, role_description, joined_at, hours_allocated, supervisor_id) VALUES (3, 2, 3, 'Analyst', '2023-02-15', 35, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours, actual_hours, notes) VALUES (3, 1, 'Unit Tests', 3, '2023-11-30', 40, 35, 'Critical path');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours, actual_hours, notes) VALUES (4, 1, 'Deploy', 4, '2023-12-15', 10, 8, 'Final Release');
UPDATE projects SET internal_code = 'APL-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'HRM-001' WHERE project_id = 2;
UPDATE project_tasks SET priority_weight = 0.9 WHERE task_id = 1;
UPDATE project_tasks SET priority_weight = 0.5 WHERE task_id = 2;
UPDATE project_tasks SET priority_weight = 0.8 WHERE task_id = 3;
UPDATE project_tasks SET priority_weight = 1.0 WHERE task_id = 4;
UPDATE project_tasks SET dependency_id = 1 WHERE task_id = 3;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (8, 'Hannah', 'Abbott', 'hannah@company.com', '2023-12-01', 45000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role_description, joined_at, hours_allocated, supervisor_id) VALUES (4, 1, 8, 'Intern', '2023-12-05', 20, 1);
UPDATE departments SET updated_at = CURRENT_TIMESTAMP WHERE department_id = 101;
UPDATE departments SET updated_at = CURRENT_TIMESTAMP WHERE department_id = 102;
UPDATE employees SET created_at = CURRENT_TIMESTAMP WHERE employee_id < 10;
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status, version_number, internal_code) VALUES (3, 'Icarus', '2024-01-01', '2024-06-01', 101, 3, 'Active', 1, 'ICR-001');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, joined_at, hours_allocated, supervisor_id) VALUES (5, 3, 4, 'Manager', '2024-01-02', 10, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours, actual_hours, notes, priority_weight, dependency_id) VALUES (5, 3, 'Architecture', 4, '2024-01-15', 50, 45, 'Core logic', 1.0, NULL);
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 4;
UPDATE projects SET status = 'Done' WHERE project_id = 1;
UPDATE employees SET salary = salary + 2000 WHERE employee_id = 2;
UPDATE employees SET salary = salary + 2000 WHERE employee_id = 3;
UPDATE employees SET salary = salary + 2000 WHERE employee_id = 4;
UPDATE departments SET budget = budget - 10000 WHERE department_id = 102;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (9, 'Ian', 'Malcolm', 'ian@company.com', '2024-02-01', 90000.00);
UPDATE project_members SET hours_allocated = hours_allocated + 5 WHERE project_id = 3;
UPDATE project_tasks SET notes = 'Completed on time' WHERE task_id = 2;
UPDATE employees SET is_active = FALSE WHERE employee_id = 8;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 3;
UPDATE projects SET is_confidential = FALSE WHERE project_id = 1 OR project_id = 2;
INSERT INTO project_members (member_id, project_id, employee_id, role_description, joined_at, hours_allocated, supervisor_id) VALUES (6, 3, 9, 'Scientist', '2024-02-05', 40, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, estimated_hours, actual_hours, notes, priority_weight, dependency_id) VALUES (6, 3, 'Safety Review', 9, '2024-03-01', 20, 0, 'Risk Assessment', 0.9, 5);
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 2;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 3;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 4;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 5;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 6;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 7;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 8;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 9;
UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE projects SET version_number = 2 WHERE project_id = 2;
UPDATE employees SET hire_date = '2024-01-01' WHERE employee_id = 9;
UPDATE departments SET location_city = 'San Francisco' WHERE department_id = 101;
UPDATE departments SET location_city = 'Austin' WHERE department_id = 102;
COMMIT;