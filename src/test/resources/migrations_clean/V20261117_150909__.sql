DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS inventory_audit;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date DATE
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    user_id INTEGER REFERENCES employees(emp_id),
    login_time TIMESTAMP,
    ip_address VARCHAR(45),
    is_active BOOLEAN
);

CREATE TABLE inventory_audit (
    audit_id SERIAL PRIMARY KEY,
    item_code VARCHAR(50),
    change_type VARCHAR(20),
    quantity_delta INTEGER,
    timestamp TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    event_description TEXT,
    log_severity INTEGER,
    created_at TIMESTAMP
);

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT ALL PRIVILEGES ON TABLE inventory_audit TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_logs TO service_admin;
GRANT INSERT, UPDATE ON user_sessions TO service_admin;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Building B', 400000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 72000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-07-10', 65000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (105, 5, 'Edward', 'Norton', 'edward@company.com', '2018-09-12', 110000.00);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (1001, 'Alpha', '2023-01-01', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (1002, 'Beta', '2023-02-15', 102, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (1003, 'Gamma', '2023-03-10', 105, 'Active');

INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (5001, 1001, 101, 'Setup DB', 1, '2023-05-01');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (5002, 1001, 102, 'Write API', 2, '2023-06-01');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (5003, 1003, 105, 'Resource Planning', 1, '2023-05-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN phone_line VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE inventory_audit ADD COLUMN user_performed VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN entry_category VARCHAR(50);

UPDATE employees SET phone_number = '555-0101', office_room = '101A' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', office_room = '101B' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', office_room = '202C' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', office_room = '303D' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', office_room = '404E' WHERE emp_id = 105;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1001;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 1002;
UPDATE projects SET budget_estimate = 120000.00 WHERE project_id = 1003;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_id = 105 WHERE dept_id = 5;

UPDATE tasks SET description = 'Initial setup of project environment' WHERE task_id = 5001;
UPDATE tasks SET description = 'Develop RESTful endpoints' WHERE task_id = 5002;
UPDATE tasks SET description = 'Allocate resources for quarter' WHERE task_id = 5003;

UPDATE employees SET emergency_contact = 'Jane Smith' WHERE emp_id = 101;
UPDATE employees SET emergency_contact = 'Sally Jones' WHERE emp_id = 102;
UPDATE employees SET emergency_contact = 'Mark Brown' WHERE emp_id = 103;
UPDATE employees SET emergency_contact = 'John Prince' WHERE emp_id = 104;
UPDATE employees SET emergency_contact = 'Alice Norton' WHERE emp_id = 105;

UPDATE departments SET phone_line = 'EXT-1001' WHERE dept_id = 1;
UPDATE departments SET phone_line = 'EXT-1002' WHERE dept_id = 2;
UPDATE departments SET phone_line = 'EXT-1003' WHERE dept_id = 3;
UPDATE departments SET phone_line = 'EXT-1004' WHERE dept_id = 4;
UPDATE departments SET phone_line = 'EXT-1005' WHERE dept_id = 5;

UPDATE projects SET priority_level = 1 WHERE project_id = 1001;
UPDATE projects SET priority_level = 3 WHERE project_id = 1002;
UPDATE projects SET priority_level = 2 WHERE project_id = 1003;

UPDATE inventory_audit SET user_performed = 'admin' WHERE audit_id > 0;
UPDATE project_logs SET entry_category = 'SYSTEM' WHERE log_id > 0;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE user_sessions ADD COLUMN device_info VARCHAR(255);
ALTER TABLE employees ADD COLUMN qualification VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_logs ADD COLUMN resolved_by INTEGER;

UPDATE employees SET qualification = 'BSc' WHERE emp_id = 101;
UPDATE employees SET qualification = 'MSc' WHERE emp_id = 102;
UPDATE employees SET qualification = 'PhD' WHERE emp_id = 103;
UPDATE employees SET qualification = 'BSc' WHERE emp_id = 104;
UPDATE employees SET qualification = 'MBA' WHERE emp_id = 105;

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 1001;
UPDATE projects SET client_name = 'Beta Ltd' WHERE project_id = 1002;
UPDATE projects SET client_name = 'Gamma LLC' WHERE project_id = 1003;

UPDATE departments SET floor_number = 1 WHERE dept_id = 1;
UPDATE departments SET floor_number = 2 WHERE dept_id = 2;
UPDATE departments SET floor_number = 3 WHERE dept_id = 3;
UPDATE departments SET floor_number = 1 WHERE dept_id = 4;
UPDATE departments SET floor_number = 2 WHERE dept_id = 5;

UPDATE tasks SET completion_percentage = 100 WHERE task_id = 5001;
UPDATE tasks SET completion_percentage = 50 WHERE task_id = 5002;
UPDATE tasks SET completion_percentage = 25 WHERE task_id = 5003;

ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE inventory_audit ADD COLUMN warehouse_id INTEGER;
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;

UPDATE employees SET remote_work = TRUE WHERE emp_id = 101;
UPDATE employees SET remote_work = FALSE WHERE emp_id = 102;
UPDATE employees SET remote_work = TRUE WHERE emp_id = 103;
UPDATE employees SET remote_work = TRUE WHERE emp_id = 104;
UPDATE employees SET remote_work = FALSE WHERE emp_id = 105;

UPDATE departments SET cost_center = 'CC-001' WHERE dept_id = 1;
UPDATE departments SET cost_center = 'CC-002' WHERE dept_id = 2;
UPDATE departments SET cost_center = 'CC-003' WHERE dept_id = 3;
UPDATE departments SET cost_center = 'CC-004' WHERE dept_id = 4;
UPDATE departments SET cost_center = 'CC-005' WHERE dept_id = 5;

UPDATE tasks SET category = 'Development' WHERE task_id = 5001;
UPDATE tasks SET category = 'Development' WHERE task_id = 5002;
UPDATE tasks SET category = 'Management' WHERE task_id = 5003;

UPDATE departments SET fiscal_year = 2024 WHERE dept_id > 0;
UPDATE projects SET region = 'North' WHERE project_id = 1001;
UPDATE projects SET region = 'South' WHERE project_id = 1002;
UPDATE projects SET region = 'East' WHERE project_id = 1003;

ALTER TABLE employees ADD COLUMN last_evaluation_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(500);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_sessions ADD COLUMN expires_at TIMESTAMP;
ALTER TABLE inventory_audit ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);

UPDATE employees SET last_evaluation_score = 4.5 WHERE emp_id = 101;
UPDATE employees SET last_evaluation_score = 4.2 WHERE emp_id = 102;
UPDATE employees SET last_evaluation_score = 3.9 WHERE emp_id = 103;
UPDATE employees SET last_evaluation_score = 4.8 WHERE emp_id = 104;
UPDATE employees SET last_evaluation_score = 4.1 WHERE emp_id = 105;

UPDATE departments SET head_of_department = 'Alice Smith' WHERE dept_id = 1;
UPDATE departments SET head_of_department = 'Charlie Brown' WHERE dept_id = 2;
UPDATE departments SET head_of_department = 'Diana Prince' WHERE dept_id = 3;
UPDATE departments SET head_of_department = 'Edward Norton' WHERE dept_id = 5;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 5002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 5003;

UPDATE projects SET total_budget_allocated = 100000.00 WHERE project_id = 1001;
UPDATE projects SET total_budget_allocated = 150000.00 WHERE project_id = 1002;
UPDATE projects SET total_budget_allocated = 250000.00 WHERE project_id = 1003;

UPDATE departments SET region_code = 'US-E' WHERE dept_id = 1;
UPDATE departments SET region_code = 'US-W' WHERE dept_id = 2;
UPDATE departments SET region_code = 'US-C' WHERE dept_id = 3;
UPDATE departments SET region_code = 'US-N' WHERE dept_id = 4;
UPDATE departments SET region_code = 'US-S' WHERE dept_id = 5;

ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN;
ALTER TABLE user_sessions ADD COLUMN browser_string VARCHAR(500);
ALTER TABLE inventory_audit ADD COLUMN verified_by VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN log_reference_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN description_text TEXT;

UPDATE employees SET preferred_language = 'EN' WHERE emp_id > 0;
UPDATE projects SET tech_stack = 'PostgreSQL, Java' WHERE project_id = 1001;
UPDATE projects SET tech_stack = 'React, Node' WHERE project_id = 1002;
UPDATE projects SET tech_stack = 'Python, AWS' WHERE project_id = 1003;

UPDATE departments SET is_profit_center = TRUE WHERE dept_id = 1;
UPDATE departments SET is_profit_center = FALSE WHERE dept_id = 3;
UPDATE tasks SET is_blocking = TRUE WHERE task_id = 5001;
UPDATE tasks SET is_blocking = FALSE WHERE task_id > 5001;

UPDATE projects SET delivery_phase = 'Development' WHERE project_id = 1001;
UPDATE projects SET delivery_phase = 'Design' WHERE project_id = 1002;
UPDATE projects SET delivery_phase = 'Testing' WHERE project_id = 1003;

UPDATE departments SET description_text = 'Primary Engineering Hub' WHERE dept_id = 1;
UPDATE departments SET description_text = 'Marketing Strategy' WHERE dept_id = 2;
UPDATE departments SET description_text = 'Human Resource Management' WHERE dept_id = 3;
UPDATE departments SET description_text = 'Global Sales Force' WHERE dept_id = 4;
UPDATE departments SET description_text = 'Operational Excellence' WHERE dept_id = 5