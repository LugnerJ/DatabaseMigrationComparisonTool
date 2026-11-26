DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT ON project_tasks TO worker_user;
GRANT SELECT ON project_assignments TO worker_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 92000, TRUE);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', 2, '2019-11-10', 78000, TRUE);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (502, 'Web Portal', '2024-02-01', '2024-06-30', 'PLANNING', 2);

INSERT INTO project_tasks VALUES (1001, 501, 'Database Schema Design', 101, '2024-03-01', 40);
INSERT INTO project_tasks VALUES (1002, 501, 'API Development', 102, '2024-04-01', 80);
INSERT INTO project_tasks VALUES (1003, 502, 'UI Prototyping', 103, '2024-03-15', 60);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Lead Architect', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 501, 102, 'Backend Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 502, 103, 'Frontend Lead', CURRENT_TIMESTAMP);

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;

UPDATE departments SET contact_email = 'eng@example.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'mkt@example.com' WHERE department_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE projects SET sponsor_name = 'Director of Engineering' WHERE project_id = 501;
UPDATE projects SET sponsor_name = 'VP of Marketing' WHERE project_id = 502;
UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 'MEDIUM' WHERE task_id = 1002;
UPDATE project_tasks SET priority_level = 'LOW' WHERE task_id = 1003;
UPDATE project_assignments SET is_primary_assignment = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_primary_assignment = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_primary_assignment = TRUE WHERE assignment_id = 3;

COMMENT ON TABLE departments IS 'Stores information about organizational departments';
COMMENT ON TABLE employees IS 'Contains personal and professional data of employees';
COMMENT ON TABLE projects IS 'Tracks project lifecycle and management details';
COMMENT ON TABLE project_tasks IS 'Granular work items linked to specific projects';
COMMENT ON TABLE project_assignments IS 'Links employees to projects with assigned roles';

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 10;