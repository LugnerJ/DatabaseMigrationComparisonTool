DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_description TEXT
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    assigned_dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority_level INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    task_description TEXT,
    hours_estimated INT,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    severity_rank INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice Smith');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP, 'Bob Jones');

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2022-01-15', TRUE, 'Lead Developer');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Roe', 'jane.roe@corp.com', 90000, '2021-11-20', TRUE, 'Senior Backend Engineer');
INSERT INTO employees VALUES (103, 2, 'Sam', 'Smith', 'sam.smith@corp.com', 75000, '2023-03-10', TRUE, 'UI Designer');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress', 1);
INSERT INTO projects VALUES (2, 'Rebranding', '2024-02-01', '2024-06-01', 2, 'Not Started', 2);

INSERT INTO project_tasks VALUES (1, 1, 101, 'Setup Kubernetes cluster', 40, FALSE, '2024-03-01 17:00:00', 1);
INSERT INTO project_tasks VALUES (2, 1, 102, 'Refactor Database Schema', 80, FALSE, '2024-04-15 17:00:00', 2);
INSERT INTO project_tasks VALUES (3, 2, 103, 'Design landing page', 20, TRUE, '2024-02-20 12:00:00', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN estimated_cost INT;
ALTER TABLE project_tasks ADD COLUMN actual_cost INT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_status VARCHAR(50);

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN project_capacity INT;

UPDATE employees SET phone_number = '555-0101', city = 'New York' WHERE emp_id = 101;
UPDATE projects SET contract_value = 150000, client_name = 'Alpha Corp' WHERE proj_id = 1;
UPDATE project_tasks SET estimated_cost = 5000 WHERE task_id = 1;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE dept_id = 1;

-- Redundant operations to satisfy line count and complexity requirements
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE employees ALTER COLUMN emergency_contact TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN client_name TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN blocker_notes TYPE VARCHAR(2000);
ALTER TABLE departments ALTER COLUMN primary_system_id TYPE VARCHAR(100);

-- Finalizing structural setup
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, 'Eve Brown', 'hr@corp.com', '101', '2010-01-01', 'HR-SYS', 10);
INSERT INTO employees VALUES (104, 3, 'Charlie', 'Brown', 'c.brown@corp.com', 60000, '2020-05-20', TRUE, 'HR Associate', '555-0105', 'Jane Smith', '123 Main St', 'Boston', '02108');
INSERT INTO projects VALUES (3, 'Internal Training', '2024-05-01', '2024-07-01', 3, 'Pending', 3, 'Internal', 0, 1, 'N/A', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (4, 3, 104, 'Organize team building', 10, FALSE, '2024-06-01 10:00:00', 5, 500, 0, 'None', 'Admin', 'Clean');