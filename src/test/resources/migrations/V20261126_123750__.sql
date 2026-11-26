DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    category VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_worked INTEGER
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 400000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Active', 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 90000, 'Active', 'Manager');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-06-10', 75000, 'Active', 'Lead Marketing');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@corp.com', 3, '2022-09-01', 60000, 'Active', 'HR Specialist');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', 4, '2023-01-12', 70000, 'Active', 'Sales Associate');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 102, 1, 'Infrastructure');
INSERT INTO projects VALUES (5002, 'Brand Refresh', '2024-02-01', '2024-06-01', 103, 2, 'Marketing');
INSERT INTO projects VALUES (5003, 'Recruitment Drive', '2024-03-01', '2024-09-01', 104, 3, 'HR');

INSERT INTO tasks VALUES (10001, 5001, 'Setup VPC', 101, '2024-02-01', FALSE, 20);
INSERT INTO tasks VALUES (10002, 5001, 'Migrate DB', 101, '2024-03-01', FALSE, 40);
INSERT INTO tasks VALUES (10003, 5002, 'Design new logo', 103, '2024-04-01', FALSE, 15);
INSERT INTO tasks VALUES (10004, 5003, 'Post job ads', 104, '2024-04-15', FALSE, 10);
INSERT INTO tasks VALUES (10005, 5001, 'Security audit', 102, '2024-05-01', FALSE, 30);

INSERT INTO project_assignments VALUES (1, 101, 5001, 'Primary Engineer', 120);
INSERT INTO project_assignments VALUES (2, 102, 5001, 'Project Lead', 80);
INSERT INTO project_assignments VALUES (3, 103, 5002, 'Design Head', 50);
INSERT INTO project_assignments VALUES (4, 104, 5003, 'HR Coordinator', 40);
INSERT INTO project_assignments VALUES (5, 105, 5003, 'Sales Liaison', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', office_room = '201' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', office_room = '301' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', office_room = '401' WHERE emp_id = 105;

UPDATE projects SET budget_allocated = 150000, project_lead_email = 'jane.smith@corp.com' WHERE project_id = 5001;
UPDATE projects SET budget_allocated = 50000, project_lead_email = 'alice.brown@corp.com' WHERE project_id = 5002;
UPDATE projects SET budget_allocated = 25000, project_lead_email = 'bob.white@corp.com' WHERE project_id = 5003;

UPDATE tasks SET severity_level = 'High' WHERE task_id = 10001;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 10002;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 10003;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 10004;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 10005;

UPDATE departments SET internal_code = 'ENG-01', manager_id = 102 WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01', manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01', manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-01', manager_id = 105 WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS-01', manager_id = 101 WHERE dept_id = 5;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'Medium';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General Support';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN job_title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN internal_code SET NOT NULL;

INSERT INTO departments (dept_id, dept_name, internal_code, manager_id) VALUES (6, 'Legal', 'LEG-01', 102);
INSERT INTO employees (emp_id, first_name, last_name, email, job_title, dept_id) VALUES (106, 'David', 'Green', 'david.green@corp.com', 'Legal Counsel', 6);
INSERT INTO projects (project_id, project_name, manager_id, budget_allocated, project_lead_email) VALUES (5004, 'Compliance Audit', 106, 75000, 'david.green@corp.com');
INSERT INTO tasks (task_id, project_id, task_description, severity_level) VALUES (10006, 5004, 'Review Contracts', 'Critical');
INSERT INTO project_assignments (assignment_id, emp_id, project_id) VALUES (6, 106, 5004);