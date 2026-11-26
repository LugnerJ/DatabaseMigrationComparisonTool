DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_editor;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget NUMERIC(15, 2),
    owner_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT, UPDATE ON projects TO project_editor;
GRANT SELECT, UPDATE ON project_tasks TO project_editor;
GRANT SELECT ON employees TO project_editor;
GRANT SELECT ON departments TO project_editor;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, 101, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, 102, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, 103, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, 104, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Research', 'Building E', 750000.00, 105, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 95000.00, 1, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2020-02-01', 85000.00, 2, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2020-03-01', 75000.00, 3, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', '2020-04-01', 90000.00, 4, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2020-05-01', 110000.00, 5, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000.00, 101, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-06-01', '2023-09-30', 'Planning', 2, 50000.00, 102, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1003, 'Office Renovation', '2023-08-01', '2023-10-31', 'Not Started', 3, 20000.00, 103, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1004, 'Global Sales Drive', '2023-09-01', '2024-03-31', 'Active', 1, 200000.00, 104, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1005, 'AI Research', '2023-10-01', '2025-10-01', 'Active', 1, 500000.00, 105, CURRENT_TIMESTAMP);

INSERT INTO project_tasks VALUES (1, 1001, 'Design Architecture', 'Define high-level cloud architecture', 101, '2023-02-01', FALSE, 40, 0, 'High', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (2, 1001, 'Data Migration', 'Migrate on-prem data to cloud', 101, '2023-03-01', FALSE, 120, 0, 'High', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (3, 1002, 'Logo Design', 'Design new company logo', 102, '2023-07-01', FALSE, 20, 0, 'Medium', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (4, 1004, 'Contact Leads', 'Reach out to top 50 prospects', 104, '2023-10-01', FALSE, 80, 0, 'High', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (5, 1005, 'Algorithm Study', 'Research deep learning models', 105, '2023-11-01', FALSE, 200, 0, 'High', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN grade_level INT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);