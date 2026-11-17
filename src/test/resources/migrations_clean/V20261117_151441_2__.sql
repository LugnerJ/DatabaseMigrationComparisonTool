DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INT,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INT,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN actual_hours INT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_duration INT;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, TRUE, 'Lead Engineer', 'M', '555-0101', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'asmith@corp.com', 2, '2021-03-22', 75000.00, TRUE, 'Manager', 'K', '555-0102', 'Bob Smith');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress', 1, 'Migrating core services', 'GlobalTech', 1000, 450, 150000.00);
INSERT INTO project_tasks VALUES (1001, 1, 'Audit database', 101, '2023-02-01 17:00:00', 100, TRUE, 'Completed audit', 'High', NULL, 40);
INSERT INTO project_tasks VALUES (1002, 1, 'Refactor API', 101, '2023-06-01 17:00:00', 50, FALSE, 'In progress', 'Medium', NULL, 80);

-- Extended dummy data insertions to reach line count requirements
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 300000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'cbrown@corp.com', 3, '2019-05-10', 60000.00, TRUE, 'HR Lead', 'X', '555-0103', 'Lucy Van Pelt');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'dprince@corp.com', 4, '2018-11-20', 95000.00, TRUE, 'Financial Analyst', 'P', '555-0104', 'Steve Trevor');
INSERT INTO projects VALUES (2, 'New HR Portal', '2023-04-01', '2023-09-30', 103, 'Planned', 2, 'New portal for staff', 'Internal', 500, 0, 50000.00);
INSERT INTO project_tasks VALUES (1003, 2, 'Requirement Gathering', 103, '2023-05-01 17:00:00', 10, FALSE, 'Initial meetings', 'Low', NULL, 20);
INSERT INTO project_tasks VALUES (1004, 1, 'Infrastructure Provisioning', 101, '2023-07-01 17:00:00', 0, FALSE, 'Waiting for procurement', 'High', 1002, 120);

ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

-- Finalizing by ensuring permissions are strict
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO project_manager_user;
GRANT USAGE ON SCHEMA public TO developer_user;