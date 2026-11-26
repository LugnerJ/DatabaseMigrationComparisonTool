DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours NUMERIC(6, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-10', 85000.00, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2022-06-01', 75000.00, 'Designer');

INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active', 101);
INSERT INTO projects VALUES (501, 'Brand Refresh', '2023-02-01', '2023-08-31', 'active', 103);

INSERT INTO project_tasks VALUES (1001, 500, 'Database Setup', 'Migrate DB to RDS', 1, 40.00);
INSERT INTO project_tasks VALUES (1002, 500, 'API Integration', 'Connect legacy services', 2, 80.00);
INSERT INTO project_tasks VALUES (1003, 501, 'Logo Redesign', 'Update company logo assets', 3, 20.00);

INSERT INTO project_assignments VALUES (9001, 102, 1001, CURRENT_DATE, 30.00);
INSERT INTO project_assignments VALUES (9002, 102, 1002, CURRENT_DATE, 60.00);
INSERT INTO project_assignments VALUES (9003, 103, 1003, CURRENT_DATE, 15.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE employees SET personal_phone = '555-0101' WHERE emp_id = 101;

INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', 4, '2023-01-10', 70000.00, 'Sales Rep');
INSERT INTO projects VALUES (502, 'Sales CRM Implementation', '2023-09-01', '2024-03-01', 'planned', 104);
INSERT INTO project_tasks VALUES (1004, 502, 'Vendor Selection', 'Evaluate vendors', 1, 50.00);

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO project_assignments VALUES (9004, 104, 1004, CURRENT_DATE, 10.00);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 500;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1001;

INSERT INTO project_tasks VALUES (1005, 502, 'Data Cleaning', 'Clean customer list', 2, 25.00);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE employees SET active_status = TRUE WHERE emp_id > 0;
UPDATE projects SET priority_level = 2 WHERE project_id = 501;

INSERT INTO project_assignments VALUES (9005, 101, 1004, CURRENT_DATE, 5.00);

-- Finalizing structural verification
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;