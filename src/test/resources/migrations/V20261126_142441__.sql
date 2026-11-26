DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER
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

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'London', 200000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 95000, 2);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects VALUES (2, 'System Upgrade', '2023-02-01', '2023-06-01', 101, 'Completed');

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 102, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 102, 'Tester');

INSERT INTO project_tasks VALUES (1, 1, 'Setup environment', 102, '2023-02-15', 1);
INSERT INTO project_tasks VALUES (2, 1, 'Configure security', 101, '2023-03-01', 1);
INSERT INTO project_tasks VALUES (3, 2, 'Update servers', 102, '2023-04-10', 2);
INSERT INTO project_tasks VALUES (4, 2, 'Clean cache', 102, '2023-04-15', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(50)[];
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

UPDATE employees SET middle_name = 'Ann', phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'James', phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Ray', phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET priority_level = 1, budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE projects SET priority_level = 2, budget_estimate = 50000.00 WHERE project_id = 2;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 22 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 10, actual_hours = 12 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 5, actual_hours = 4 WHERE task_id = 4;

UPDATE departments SET manager_email = 'hr_lead@company.com' WHERE dept_id = 2;
UPDATE departments SET manager_email = 'eng_lead@company.com' WHERE dept_id = 1;

ALTER TABLE employees RENAME TO staff_records;
ALTER TABLE staff_records RENAME COLUMN emp_id TO id;
ALTER TABLE projects RENAME TO initiative_plans;
ALTER TABLE initiative_plans RENAME COLUMN project_id TO id;
ALTER TABLE departments RENAME TO company_divisions;
ALTER TABLE company_divisions RENAME COLUMN dept_id TO id;
ALTER TABLE project_tasks RENAME TO work_assignments;
ALTER TABLE work_assignments RENAME COLUMN task_id TO id;

COMMIT;