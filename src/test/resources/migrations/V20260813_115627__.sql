DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, 'Alice Smith', NOW(), NOW());
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, 'Bob Jones', NOW(), NOW());
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, 'Charlie Brown', NOW(), NOW());
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 300000.00, 'Diana Prince', NOW(), NOW());
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 400000.00, 'Edward Norton', NOW(), NOW());

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, TRUE, 3);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, TRUE, 4);
INSERT INTO employees VALUES (103, 2, 'Mike', 'Ross', 'mike.r@corp.com', '2019-11-05', 75000.00, TRUE, 2);
INSERT INTO employees VALUES (104, 3, 'Rachel', 'Zane', 'rachel.z@corp.com', '2022-07-12', 68000.00, TRUE, 2);
INSERT INTO employees VALUES (105, 5, 'Harvey', 'Specter', 'harvey.s@corp.com', '2015-08-30', 120000.00, TRUE, 5);

INSERT INTO projects VALUES (1001, 'Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', '2023-12-31', 'Active', 100000.00, 1);
INSERT INTO projects VALUES (1002, 'Brand Overhaul', 'Update company identity', '2023-02-01', '2023-06-30', 'Completed', 50000.00, 2);
INSERT INTO projects VALUES (1003, 'Global Expansion', 'Reach new markets', '2023-09-01', '2024-09-01', 'Planning', 500000.00, 1);
INSERT INTO projects VALUES (1004, 'Internal Audit', 'Review fiscal reports', '2023-10-01', '2023-11-01', 'In Progress', 20000.00, 3);
INSERT INTO projects VALUES (1005, 'Warehouse Automation', 'Automate logistics', '2023-11-15', '2024-11-15', 'Planning', 300000.00, 2);

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup VPC', 'Configure network settings', 101, '2023-02-01', TRUE, 40);
INSERT INTO project_tasks VALUES (5002, 1001, 'Migrate DB', 'Export and import production data', 102, '2023-03-01', FALSE, 120);
INSERT INTO project_tasks VALUES (5003, 1002, 'Design Logo', 'Create vector assets', 103, '2023-03-15', TRUE, 60);
INSERT INTO project_tasks VALUES (5004, 1004, 'Collect Files', 'Gather invoices', 104, '2023-10-15', FALSE, 20);
INSERT INTO project_tasks VALUES (5005, 1005, 'Order Bots', 'Place order for robotic arms', 105, '2023-12-01', FALSE, 200);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;

UPDATE employees SET phone_number = '555-0101', home_address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', home_address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', home_address = '789 Pine Ln' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', home_address = '321 Elm Dr' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', home_address = '654 Birch Rd' WHERE emp_id = 105;

UPDATE projects SET manager_id = 101 WHERE project_id = 1001;
UPDATE projects SET manager_id = 103 WHERE project_id = 1002;
UPDATE projects SET manager_id = 105 WHERE project_id = 1003;

UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 5001;
UPDATE project_tasks SET priority_level = 'Critical' WHERE task_id = 5002;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 5003;
UPDATE project_tasks SET priority_level = 'Low' WHERE task_id = 5004;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 5005;

UPDATE departments SET description = 'All software and hardware dev' WHERE dept_id = 1;
UPDATE departments SET description = 'Public relations and sales' WHERE dept_id = 2;
UPDATE departments SET description = 'Employee management and benefits' WHERE dept_id = 3;
UPDATE departments SET description = 'Accounts and audit' WHERE dept_id = 4;
UPDATE departments SET description = 'Supply chain and warehousing' WHERE dept_id = 5;

-- Ensuring data integrity markers
INSERT INTO project_members VALUES (1, 1001, 101, '2023-01-01', 'Lead Developer');
INSERT INTO project_members VALUES (2, 1001, 102, '2023-01-01', 'DBA');
INSERT INTO project_members VALUES (3, 1002, 103, '2023-02-01', 'Designer');
INSERT INTO project_members VALUES (4, 1004, 104, '2023-10-01', 'Auditor');
INSERT INTO project_members VALUES (5, 1005, 105, '2023-11-15', 'Project Lead');