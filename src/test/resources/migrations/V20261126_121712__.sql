DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location_city TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_name TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (5, 'Research', 'Boston', 600000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Alice', 'Johnson', 'alice.johnson@company.com', 2, '2019-11-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Bob', 'Brown', 'bob.brown@company.com', 3, '2022-05-10', 60000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@company.com', 4, '2023-02-14', 70000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (2, 'Brand Refresh', '2023-06-01', '2023-12-01', 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (3, 'Employee Portal', '2024-01-01', '2024-06-01', 'Pending');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (4, 'Q4 Sales Drive', '2023-10-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5, 'AI Research', '2023-08-01', '2024-08-01', 'Active');

INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 1, 40);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (2, 1, 'API Integration', 2, 80);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (3, 2, 'Logo Design', 1, 20);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (4, 3, 'Requirements Gathering', 3, 10);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (5, 5, 'Model Training', 1, 160);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_name) VALUES (1, 1, 1, '2023-01-02', 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_name) VALUES (2, 2, 1, '2023-01-02', 'Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_name) VALUES (3, 3, 2, '2023-06-05', 'Designer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_name) VALUES (4, 4, 3, '2024-01-05', 'HR Coordinator');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_name) VALUES (5, 5, 4, '2023-10-02', 'Sales Lead');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN completed_date DATE;
ALTER TABLE departments ADD COLUMN internal_code TEXT;

UPDATE employees SET phone_number = '555-0101', address = '123 Main St' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Ln' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '101 Elm St' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '202 Maple Dr' WHERE employee_id = 5;

UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 3 WHERE project_id = 2;
UPDATE projects SET manager_id = 4 WHERE project_id = 3;
UPDATE projects SET manager_id = 5 WHERE project_id = 4;
UPDATE projects SET manager_id = 1 WHERE project_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SLS-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RSH-05' WHERE department_id = 5;

ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
UPDATE tasks SET difficulty_level = 5 WHERE task_id = 1;
UPDATE tasks SET difficulty_level = 8 WHERE task_id = 2;
UPDATE tasks SET difficulty_level = 3 WHERE task_id = 3;
UPDATE tasks SET difficulty_level = 2 WHERE task_id = 4;
UPDATE tasks SET difficulty_level = 10 WHERE task_id = 5;

ALTER TABLE projects ADD COLUMN category TEXT;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;
UPDATE projects SET category = 'Internal Tool' WHERE project_id = 3;
UPDATE projects SET category = 'Sales' WHERE project_id = 4;
UPDATE projects SET category = 'R&D' WHERE project_id = 5;

ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
UPDATE employees SET performance_rating = 4.5 WHERE employee_id = 1;
UPDATE employees SET performance_rating = 4.8 WHERE employee_id = 2;
UPDATE employees SET performance_rating = 4.2 WHERE employee_id = 3;
UPDATE employees SET performance_rating = 3.9 WHERE employee_id = 4;
UPDATE employees SET performance_rating = 4.9 WHERE employee_id = 5;

ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
UPDATE project_assignments SET workload_percentage = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET workload_percentage = 80 WHERE assignment_id = 2;
UPDATE project_assignments SET workload_percentage = 50 WHERE assignment_id = 3;
UPDATE project_assignments SET workload_percentage = 30 WHERE assignment_id = 4;
UPDATE project_assignments SET workload_percentage = 100 WHERE assignment_id = 5;

ALTER TABLE tasks ADD COLUMN is_critical BOOLEAN;
UPDATE tasks SET is_critical = TRUE WHERE task_id = 1;
UPDATE tasks SET is_critical = FALSE WHERE task_id = 2;
UPDATE tasks SET is_critical = FALSE WHERE task_id = 3;
UPDATE tasks SET is_critical = FALSE WHERE task_id = 4;
UPDATE tasks SET is_critical = TRUE WHERE task_id = 5;

ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
UPDATE departments SET is_active = TRUE WHERE department_id = 1;
UPDATE departments SET is_active = TRUE WHERE department_id = 2;
UPDATE departments SET is_active = TRUE WHERE department_id = 3;
UPDATE departments SET is_active = TRUE WHERE department_id = 4;
UPDATE departments SET is_active = TRUE WHERE department_id = 5;

ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
UPDATE projects SET priority_rank = 1 WHERE project_id = 1;
UPDATE projects SET priority_rank = 3 WHERE project_id = 2;
UPDATE projects SET priority_rank = 5 WHERE project_id = 3;
UPDATE projects SET priority_rank = 2 WHERE project_id = 4;
UPDATE projects SET priority_rank = 1 WHERE project_id = 5;

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
UPDATE employees SET is_remote = TRUE WHERE employee_id = 1;
UPDATE employees SET is_remote = FALSE WHERE employee_id = 2;
UPDATE employees SET is_remote = TRUE WHERE employee_id = 3;
UPDATE employees SET is_remote = FALSE WHERE employee_id = 4;
UPDATE employees SET is_remote = TRUE WHERE employee_id = 5;

ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN;
UPDATE project_assignments SET approved_by_manager = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET approved_by_manager = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET approved_by_manager = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET approved_by_manager = FALSE WHERE assignment_id = 4;
UPDATE project_assignments SET approved_by_manager = TRUE WHERE assignment_id = 5;

ALTER TABLE tasks ADD COLUMN tags TEXT;
UPDATE tasks SET tags = 'infrastructure,database' WHERE task_id = 1;
UPDATE tasks SET tags = 'backend,api' WHERE task_id = 2;
UPDATE tasks SET tags = 'design' WHERE task_id = 3;
UPDATE tasks SET tags = 'hr,process' WHERE task_id = 4;
UPDATE tasks SET tags = 'ai,research' WHERE task_id = 5;

ALTER TABLE projects ADD COLUMN notes TEXT;
UPDATE projects SET notes = 'Critical path item' WHERE project_id = 1;
UPDATE projects SET notes = 'Requires agency review' WHERE project_id = 2;
UPDATE projects SET notes = 'Internal team only' WHERE project_id = 3;
UPDATE projects SET notes = 'High impact' WHERE project_id = 4;
UPDATE projects SET notes = 'Experimental' WHERE project_id = 5;

ALTER TABLE departments ADD COLUMN manager_name TEXT;
UPDATE departments SET manager_name = 'Sarah Williams' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Mike Ross' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Rachel Zane' WHERE department_id = 3;
UPDATE departments SET manager_name = 'Louis Litt' WHERE department_id = 4;
UPDATE departments SET manager_name = 'Jessica Pearson' WHERE department_id = 5;