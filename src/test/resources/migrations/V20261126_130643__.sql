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
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_description TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    estimated_cost NUMERIC(15, 2),
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    complexity_score INTEGER,
    progress_percentage INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role VARCHAR(50),
    hours_allocated NUMERIC(8, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    start_date DATE,
    end_date DATE,
    remarks TEXT,
    internal_ref_id VARCHAR(50)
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
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'Alice Smith');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, '2020-05-15', 'Bob Jones');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2021-02-10', 75000.00, 1, TRUE, 'Senior Engineer', '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Roe', 'jroe@corp.com', '2021-03-20', 72000.00, 1, TRUE, 'Junior Engineer', '555-0102');

INSERT INTO projects VALUES (1001, 'Portal Migration', '2023-01-01', '2023-12-31', 'Active', 100000.00, 1, 1, 101, 'Migration of legacy web portal');
INSERT INTO projects VALUES (1002, 'Mobile App', '2023-06-01', '2024-06-01', 'Planning', 80000.00, 2, 1, 101, 'New React Native app');

INSERT INTO tasks VALUES (5001, 1001, 'Setup CI/CD', '2023-02-01', 101, 5, 100, 'Using Jenkins', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO tasks VALUES (5002, 1001, 'Database Schema', '2023-02-15', 102, 8, 80, 'PostgreSQL migration', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO tasks VALUES (5003, 1002, 'UX Prototype', '2023-07-01', 102, 4, 20, 'Figma mockups', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1001, 101, 'Lead', 40.0, TRUE, '2023-01-01', '2023-12-31', 'Primary lead', 'REF-001');
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Developer', 35.0, FALSE, '2023-01-01', '2023-12-31', 'Support', 'REF-002');
INSERT INTO project_assignments VALUES (3, 1002, 102, 'Developer', 20.0, FALSE, '2023-06-01', '2024-06-01', 'Support', 'REF-003');

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);

UPDATE employees SET seniority_level = 3 WHERE employee_id = 101;
UPDATE employees SET seniority_level = 2 WHERE employee_id = 102;
UPDATE projects SET version_number = '1.0.0' WHERE project_id = 1001;
UPDATE projects SET documentation_url = 'https://wiki.corp.com/projects/1001' WHERE project_id = 1001;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 5001;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 5002;
UPDATE departments SET cost_center = 'CC-100' WHERE department_id = 1;
UPDATE departments SET cost_center = 'CC-200' WHERE department_id = 2;

-- Placeholder for extended logic to ensure row count requirements
INSERT INTO tasks (task_id, project_id, task_title, due_date, assigned_to, complexity_score, progress_percentage, notes, severity_level) 
VALUES (5004, 1002, 'Initial Auth', '2023-08-01', 101, 7, 10, 'OAuth integration', 'High');
INSERT INTO tasks (task_id, project_id, task_title, due_date, assigned_to, complexity_score, progress_percentage, notes, severity_level) 
VALUES (5005, 1002, 'Logging', '2023-08-15', 102, 3, 0, 'Centralized logging', 'Low');
INSERT INTO tasks (task_id, project_id, task_title, due_date, assigned_to, complexity_score, progress_percentage, notes, severity_level) 
VALUES (5006, 1001, 'Testing', '2023-11-01', 101, 6, 0, 'QA stage', 'Medium');