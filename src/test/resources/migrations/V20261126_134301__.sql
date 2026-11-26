DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    managed_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO project_tasks VALUES (1001, 501, 'Setup VPC', 1, 102, FALSE);
INSERT INTO project_tasks VALUES (1002, 501, 'Migrate DB', 1, 101, FALSE);
INSERT INTO project_tasks VALUES (1003, 501, 'Auth Setup', 2, 102, TRUE);
INSERT INTO project_tasks VALUES (1004, 501, 'Logs Config', 3, 101, FALSE);
INSERT INTO project_tasks VALUES (1005, 501, 'IAM Roles', 1, 102, FALSE);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE employees SET seniority_level = 'Senior' WHERE emp_id = 101;
UPDATE projects SET priority_score = 10 WHERE project_id = 501;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1003;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 1004;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 1005;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE employees SET active_status = TRUE;
UPDATE projects SET client_name = 'Global Corp';
UPDATE departments SET head_manager_id = 101 WHERE dept_id = 1;
UPDATE project_members SET hours_allocated = 100;
UPDATE project_tasks SET due_date = '2023-12-01';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_cap NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
UPDATE employees SET last_login = CURRENT_TIMESTAMP;
UPDATE departments SET region = 'North America';
UPDATE projects SET budget_cap = 1000000.00;
UPDATE project_tasks SET complexity_rating = 5;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
UPDATE departments SET category = 'Technology';
UPDATE employees SET phone_number = '555-0101';
UPDATE projects SET external_id = 'PRJ-X-99';
UPDATE project_members SET start_date = CURRENT_DATE;
UPDATE project_tasks SET description = 'Detailed technical implementation';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN auditor_id INTEGER;
UPDATE departments SET is_active = TRUE;
UPDATE employees SET home_address = '123 Main St';
UPDATE projects SET is_confidential = FALSE;
UPDATE project_members SET vacation_days = 20;
UPDATE project_tasks SET auditor_id = 101;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE departments SET tax_id = 'TX-999';
UPDATE employees SET profile_picture_url = 'https://example.com/p.jpg';
UPDATE projects SET phase = 'Implementation';
UPDATE project_members SET certification_level = 'Expert';
UPDATE project_tasks SET severity_level = 'High';
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(500);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
UPDATE departments SET description = 'Core engineering teams';
UPDATE employees SET emergency_contact = 'Jane Doe';
UPDATE projects SET steering_committee = 'Board of Directors';
UPDATE project_members SET access_level = 5;
UPDATE project_tasks SET blocker_id = 0;