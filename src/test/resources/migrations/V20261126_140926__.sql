DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    created_by VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(50),
    assignment_date DATE,
    hours_allocated INTEGER,
    notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Marketing', 200000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000, 'Building C');
INSERT INTO departments VALUES (4, 'Sales', 300000, 'Building D');
INSERT INTO departments VALUES (5, 'Research', 750000, 'Building E');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 1, TRUE, 'Lead Engineer', NULL);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 75000, 1, TRUE, 'Developer', 101);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-10', 90000, 2, TRUE, 'Manager', NULL);
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bwhite@corp.com', '2022-05-01', 60000, 1, TRUE, 'Junior Dev', 101);
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', '2023-01-20', 55000, 4, TRUE, 'Sales Rep', NULL);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000);
INSERT INTO projects VALUES (2, 'New Website', '2023-02-01', '2023-06-01', 'Planning', 2, 50000);
INSERT INTO projects VALUES (3, 'Internal Tools', '2023-03-01', '2024-03-01', 'In Progress', 3, 75000);
INSERT INTO projects VALUES (4, 'Marketing Campaign', '2023-04-01', '2023-09-01', 'Active', 1, 200000);
INSERT INTO projects VALUES (5, 'AI Research', '2023-06-01', '2025-06-01', 'Active', 1, 500000);

INSERT INTO tasks VALUES (1, 1, 101, 'Setup Database', 40, 35, TRUE, 'High', 'Admin');
INSERT INTO tasks VALUES (2, 1, 102, 'API Endpoints', 80, 70, FALSE, 'Medium', 'Admin');
INSERT INTO tasks VALUES (3, 2, 102, 'Frontend Layout', 60, 20, FALSE, 'Low', 'Admin');
INSERT INTO tasks VALUES (4, 3, 104, 'Refactor UI', 100, 50, FALSE, 'Medium', 'Admin');
INSERT INTO tasks VALUES (5, 4, 105, 'Social Media Ads', 20, 10, TRUE, 'Low', 'Admin');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', '2023-01-01', 500, 'Primary architect');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Contributor', '2023-01-05', 400, 'Feature work');
INSERT INTO project_assignments VALUES (3, 2, 102, 'Lead', '2023-02-05', 300, 'UI implementation');
INSERT INTO project_assignments VALUES (4, 3, 104, 'Contributor', '2023-03-05', 200, 'Bug fixes');
INSERT INTO project_assignments VALUES (5, 4, 105, 'Lead', '2023-04-10', 100, 'Ads management');

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;

UPDATE projects SET project_manager_id = 101 WHERE project_id = 1;
UPDATE projects SET project_manager_id = 101 WHERE project_id = 2;
UPDATE projects SET project_manager_id = 101 WHERE project_id = 3;
UPDATE projects SET project_manager_id = 103 WHERE project_id = 4;
UPDATE projects SET project_manager_id = 101 WHERE project_id = 5;

UPDATE projects SET category = 'IT' WHERE project_id IN (1, 2, 3);
UPDATE projects SET category = 'Marketing' WHERE project_id = 4;
UPDATE projects SET category = 'RD' WHERE project_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE tasks SET priority_score = 10 WHERE severity_level = 'High';
UPDATE tasks SET priority_score = 5 WHERE severity_level = 'Medium';
UPDATE tasks SET priority_score = 1 WHERE severity_level = 'Low';

UPDATE tasks SET complexity_index = 3 WHERE severity_level = 'High';
UPDATE tasks SET complexity_index = 2 WHERE severity_level = 'Medium';
UPDATE tasks SET complexity_index = 1 WHERE severity_level = 'Low';

UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR001' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SLS01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RES01' WHERE department_id = 5;

UPDATE departments SET is_remote_friendly = TRUE WHERE department_id IN (1, 2, 3);
UPDATE departments SET is_remote_friendly = FALSE WHERE department_id IN (4, 5);

UPDATE project_assignments SET phase_name = 'Phase 1' WHERE assignment_id IN (1, 3);
UPDATE project_assignments SET phase_name = 'Phase 2' WHERE assignment_id IN (2, 4);
UPDATE project_assignments SET phase_name = 'Completed' WHERE assignment_id = 5;

UPDATE project_assignments SET status_update = 'On Track' WHERE assignment_id <= 3;
UPDATE project_assignments SET status_update = 'At Risk' WHERE assignment_id > 3;

ALTER TABLE employees ADD COLUMN office_wing VARCHAR(10);
ALTER TABLE employees ADD COLUMN yearly_bonus INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

UPDATE employees SET office_wing = 'West' WHERE department_id = 1;
UPDATE employees SET office_wing = 'East' WHERE department_id = 2;
UPDATE employees SET office_wing = 'South' WHERE department_id = 3;
UPDATE employees SET office_wing = 'North' WHERE department_id = 4;
UPDATE employees SET office_wing = 'West' WHERE department_id = 5;

UPDATE employees SET yearly_bonus = salary / 10;
UPDATE projects SET is_confidential = TRUE WHERE budget_allocated > 200000;
UPDATE tasks SET milestone_name = 'Alpha' WHERE task_id = 1;
UPDATE tasks SET milestone_name = 'Beta' WHERE task_id = 2;
UPDATE tasks SET milestone_name = 'Release' WHERE task_id = 5;
UPDATE departments SET manager_name = 'Senior Staff' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Head of Marketing' WHERE department_id = 2;
UPDATE departments SET manager_name = 'HR Lead' WHERE department_id = 3;
UPDATE departments SET manager_name = 'Sales Lead' WHERE department_id = 4;
UPDATE departments SET manager_name = 'Chief Researcher' WHERE department_id = 5;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN assigned_to SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL