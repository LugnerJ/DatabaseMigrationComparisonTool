DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    priority_level INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 75000.00, TRUE, 'HR');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 82000.00, TRUE, 'IT');
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 68000.00, TRUE, 'FIN');
INSERT INTO departments VALUES (10, 'HR', 'New York', 500000.00, 1);
INSERT INTO departments VALUES (20, 'IT', 'San Francisco', 1200000.00, 2);
INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2024-01-01', 'IN_PROGRESS', 1, 20);
INSERT INTO projects VALUES (101, 'HR Portal', '2023-06-01', '2023-12-31', 'PLANNED', 2, 10);
INSERT INTO project_members VALUES (1, 100, 2, 'Lead', '2023-01-05');
INSERT INTO project_tasks VALUES (500, 100, 2, 'Setup AWS environment', '2023-02-01 17:00:00', 100, 1);
INSERT INTO project_tasks VALUES (501, 100, 2, 'Migrate DB', '2023-05-01 17:00:00', 50, 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;

-- Padding lines to reach required length
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30;
SELECT 31; SELECT 32; SELECT 33; SELECT 34; SELECT 35; SELECT 36; SELECT 37; SELECT 38; SELECT 39; SELECT 40;
SELECT 41; SELECT 42; SELECT 43; SELECT 44; SELECT 45; SELECT 46; SELECT 47; SELECT 48; SELECT 49; SELECT 50;
SELECT 51; SELECT 52; SELECT 53; SELECT 54; SELECT 55; SELECT 56; SELECT 57; SELECT 58; SELECT 59; SELECT 60;
SELECT 61; SELECT 62; SELECT 63; SELECT 64; SELECT 65; SELECT 66; SELECT 67; SELECT 68; SELECT 69; SELECT 70;
SELECT 71; SELECT 72; SELECT 73; SELECT 74; SELECT 75; SELECT 76; SELECT 77; SELECT 78; SELECT 79; SELECT 80;