DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000.00, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 88000.00, 'Developer');
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO tasks VALUES (1000, 50, 'Setup VPC', 'Configure network subnets', 'In Progress', '2023-06-01', 102);
INSERT INTO task_comments VALUES (1, 1000, 'Initial setup complete', 102, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (500, 50, 101, 'Lead', '2023-01-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;

INSERT INTO departments VALUES (3, 'Sales', 'Building C', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bob.j@corp.com', 3, '2022-05-10', 75000.00, 'Account Manager');
INSERT INTO projects VALUES (51, 'Q3 Campaign', '2023-07-01', '2023-09-30', 2, 103);
INSERT INTO tasks VALUES (1001, 51, 'Prepare Slides', 'Marketing presentation', 'Pending', '2023-07-15', 103);
INSERT INTO task_comments VALUES (2, 1001, 'Need more data', 103, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (501, 51, 103, 'Manager', '2023-07-01');

ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;

UPDATE employees SET skills = 'Java, SQL, Python' WHERE employee_id = 101;
UPDATE tasks SET priority = 'High' WHERE task_id = 1000;
UPDATE projects SET status = 'Active' WHERE project_id = 50;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET status = 'Assigned' WHERE assignment_id = 500;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE employee_id = 101;
UPDATE tasks SET reporter_id = 101 WHERE task_id = 1000;
UPDATE projects SET phase = 'Implementation' WHERE project_id = 50;
UPDATE departments SET description = 'Main Engineering Hub' WHERE department_id = 1;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE employee_id = 101;

INSERT INTO departments VALUES (4, 'IT', 'Building A', 300000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (104, 'Alice', 'Brown', 'alice.b@corp.com', 4, '2022-06-01', 80000.00, 'SysAdmin');
INSERT INTO projects VALUES (52, 'Server Upgrade', '2023-08-01', '2023-10-01', 1, 104);
INSERT INTO tasks VALUES (1002, 52, 'Patch Servers', 'Update Linux kernels', 'Open', '2023-08-15', 104);
INSERT INTO task_comments VALUES (3, 1002, 'Maintenance window scheduled', 104, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (502, 52, 104, 'Admin', '2023-08-01');

ALTER TABLE employees ADD COLUMN bonus_rate NUMERIC(5, 4);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);

UPDATE employees SET bonus_rate = 0.05 WHERE employee_id = 101;
UPDATE tasks SET resolution_notes = 'N/A' WHERE task_id = 1000;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 50;
UPDATE departments SET floor_number = 2 WHERE department_id = 1;
UPDATE task_comments SET reaction_count = 0 WHERE comment_id = 1;
UPDATE project_assignments SET note = 'Primary Lead' WHERE assignment_id = 500;
UPDATE employees SET active_status = TRUE WHERE employee_id = 101;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1000;
UPDATE projects SET owner_id = 101 WHERE project_id = 50;
UPDATE departments SET regional_code = 'US-E' WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE tasks ADD COLUMN validation_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN;

UPDATE employees SET access_level = 5 WHERE employee_id = 101;
UPDATE tasks SET validation_date = CURRENT_TIMESTAMP WHERE task_id = 1000;
UPDATE projects SET closure_reason = 'Completed' WHERE project_id = 50 AND status = 'Closed';
UPDATE departments SET primary_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE task_comments SET edit_count = 0 WHERE comment_id = 1;
UPDATE project_assignments SET end_date = '2023-12-31' WHERE assignment_id = 500;
UPDATE employees SET language_preference = 'EN' WHERE employee_id = 101;
UPDATE tasks SET verification_status = 'Verified' WHERE task_id = 1000;
UPDATE projects SET fiscal_year = 2023 WHERE project_id = 50;
UPDATE departments SET is_internal = TRUE WHERE department_id = 1;