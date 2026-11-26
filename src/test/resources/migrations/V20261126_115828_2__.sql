DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT
);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-10', 75000.00, TRUE, 'Developer');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-05-15', 85000.00, TRUE, 'Manager');
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', '2021-03-22', 65000.00, TRUE, 'Analyst');

INSERT INTO departments VALUES (101, 'Engineering', 2, 'New York', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (102, 'Analytics', 3, 'San Francisco', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO projects VALUES (1, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (2, 'Market Research', 102, '2023-02-01', '2023-08-01', 'Planning', 2);

INSERT INTO project_tasks VALUES (1, 1, 'Architecture Design', 'Design the new cloud architecture', 1, '2023-03-01', FALSE, 40, 0);
INSERT INTO project_tasks VALUES (2, 1, 'Database Setup', 'Setup RDS instances', 1, '2023-04-01', FALSE, 20, 0);
INSERT INTO project_tasks VALUES (3, 2, 'Data Cleaning', 'Clean existing datasets', 3, '2023-03-15', FALSE, 30, 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_id INT REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

UPDATE employees SET bonus_percentage = 5.50 WHERE job_title = 'Developer';
UPDATE departments SET internal_code = 'ENG-01' WHERE department_name = 'Engineering';
UPDATE departments SET internal_code = 'ANA-01' WHERE department_name = 'Analytics';
UPDATE projects SET cost_estimate = 150000.00 WHERE project_id = 1;
UPDATE projects SET cost_estimate = 50000.00 WHERE project_id = 2;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_enabled BOOLEAN
);

INSERT INTO system_config VALUES ('max_tasks', '500', TRUE);
INSERT INTO system_config VALUES ('backup_enabled', 'TRUE', TRUE);
INSERT INTO system_config VALUES ('theme', 'dark', TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN head_count INT;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN left_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);

UPDATE employees SET department_id = 101 WHERE employee_id = 1 OR employee_id = 2;
UPDATE employees SET department_id = 102 WHERE employee_id = 3;
UPDATE departments SET head_count = 20 WHERE department_id = 101;
UPDATE departments SET head_count = 15 WHERE department_id = 102;

GRANT ALL PRIVILEGES ON audit_logs TO project_manager;
GRANT ALL PRIVILEGES ON system_config TO project_manager;