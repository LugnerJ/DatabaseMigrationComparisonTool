DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    description TEXT,
    priority INT,
    due_date DATE,
    assigned_to INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 101, 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 102, 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, 1, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 75000.00, 2, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-20', 65000.00, 1, TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1, 'Website Redesign', '2023-01-01', '2023-12-31', 100000.00, 'In Progress', 101, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (2, 'API Integration', '2023-02-01', '2023-06-01', 50000.00, 'Planning', 103, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1, 1, 'Drafting UI', 'Design the user interface elements', 1, '2023-03-01', 102, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (2, 1, 'Implement Frontend', 'Develop the react components', 2, '2023-05-01', 103, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (3, 2, 'Create Documentation', 'Write the API specifications', 3, '2023-03-15', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1, 102, 'UI Designer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 1, 103, 'Frontend Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 2, 101, 'Lead Architect', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE department_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE project_assignments SET is_lead = FALSE WHERE assignment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 3;