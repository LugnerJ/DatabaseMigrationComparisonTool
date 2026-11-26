DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2000000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, TRUE, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 70000, 1, TRUE, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 65000, 2, TRUE, 'Analyst');

INSERT INTO projects VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 101, 'In Progress', 1);
INSERT INTO projects VALUES (2, 'Brand Overhaul', 'Update company logo and website', '2023-05-01', '2023-11-01', 103, 'Planning', 2);

INSERT INTO project_members VALUES (1, 1, 101, 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (3, 2, 103, 'Manager', CURRENT_TIMESTAMP);

INSERT INTO project_tasks VALUES (1001, 1, 'Infrastructure Setup', 'Configure VPC and subnets', 101, '2023-02-01', TRUE, 40);
INSERT INTO project_tasks VALUES (1002, 1, 'Data Migration', 'Move databases to RDS', 102, '2023-05-01', FALSE, 120);
INSERT INTO project_tasks VALUES (1003, 2, 'Market Research', 'Gather user feedback', 103, '2023-06-15', FALSE, 80);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET budget_estimate = 100000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 2;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority_level = 'Low' WHERE task_id = 1003;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('projects', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('project_tasks', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('departments', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('project_members', 'INSERT');

GRANT SELECT ON audit_log TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO project_manager_user;

ALTER TABLE employees RENAME TO staff_list;
ALTER TABLE staff_list RENAME COLUMN emp_id TO id;
ALTER TABLE staff_list RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_list RENAME COLUMN last_name TO family_name;

ALTER TABLE projects RENAME COLUMN project_id TO id;
ALTER TABLE projects RENAME COLUMN title TO name;
ALTER TABLE projects RENAME COLUMN manager_id TO owner_id;

ALTER TABLE project_tasks RENAME COLUMN task_id TO id;
ALTER TABLE project_tasks RENAME COLUMN task_name TO name;

ALTER TABLE departments RENAME TO units;
ALTER TABLE units RENAME COLUMN dept_id TO id;

ALTER TABLE project_members RENAME TO assignments;
ALTER TABLE assignments RENAME COLUMN member_id TO id;

INSERT INTO audit_log (table_name, operation) VALUES ('schema_rename', 'UPDATE');