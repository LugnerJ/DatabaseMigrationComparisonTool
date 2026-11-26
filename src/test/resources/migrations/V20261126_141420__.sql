DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'OPEN'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'Building E', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 85000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-07-10', 70000, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@company.com', 3, '2022-02-18', 65000, TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 'edward@company.com', 4, '2023-05-05', 75000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-06-01', '2023-11-30', 2);
INSERT INTO projects VALUES (3, 'Recruitment Drive', '2024-01-01', '2024-06-30', 3);
INSERT INTO projects VALUES (4, 'Q4 Sales Plan', '2023-09-01', '2023-12-31', 4);
INSERT INTO projects VALUES (5, 'Annual Audit', '2024-01-01', '2024-03-31', 5);

INSERT INTO tasks VALUES (1, 1, 'Setup DB', 'Initialize Postgres', 5, 'IN PROGRESS');
INSERT INTO tasks VALUES (2, 1, 'Migration Script', 'Run migration', 4, 'OPEN');
INSERT INTO tasks VALUES (3, 2, 'New Logo', 'Create vector assets', 3, 'OPEN');
INSERT INTO tasks VALUES (4, 3, 'Interview Candidates', 'Schedule rounds', 2, 'OPEN');
INSERT INTO tasks VALUES (5, 4, 'Analyze Leads', 'Process CSVs', 1, 'OPEN');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 102, 1, 'Dev', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 103, 2, 'Designer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (4, 104, 3, 'Recruiter', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5, 105, 4, 'Sales Lead', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET manager_name = 'John Manager' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Jane Marketing' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Mark HR' WHERE department_id = 3;
UPDATE departments SET manager_name = 'Sarah Sales' WHERE department_id = 4;
UPDATE departments SET manager_name = 'Bill Finance' WHERE department_id = 5;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 5;

ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN due_date DATE DEFAULT (CURRENT_DATE + INTERVAL '7 days');
ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'PLANNING';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

INSERT INTO departments VALUES (6, 'IT Support', 'Building F', 150000.00, CURRENT_TIMESTAMP, 'Alan IT');
INSERT INTO employees VALUES (106, 'Fiona', 'Green', 'fiona@company.com', 6, '2023-11-01', 60000, TRUE, '555-0101', 'Street 1', CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (6, 'Server Upgrade', '2024-02-01', '2024-05-01', 6, 2, 'PLANNING');
INSERT INTO tasks VALUES (6, 6, 'Purchase Hardware', 'New Rack', 5, 'OPEN', 10, '2024-02-15');
INSERT INTO project_assignments VALUES (6, 106, 6, 'Technician', CURRENT_TIMESTAMP, TRUE);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN external_code TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

-- Final cleanup and adjustment of constraints via updates
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 1;
UPDATE tasks SET complexity_score = 10 WHERE task_id = 1;
UPDATE departments SET external_code = 'ENG-01' WHERE department_id = 1;
UPDATE project_assignments SET notes = 'Primary lead' WHERE assignment_id = 1;
UPDATE employees SET middle_name = 'A.' WHERE employee_id = 101;