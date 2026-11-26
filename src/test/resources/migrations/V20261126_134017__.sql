DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE employee_tasks (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    task_id INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    assignment_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON departments TO app_analyst;
GRANT SELECT ON employees TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;
GRANT SELECT ON employee_tasks TO app_analyst;
GRANT SELECT ON project_assignments TO app_analyst;
INSERT INTO departments VALUES (1, 'Engineering', 'San Francisco', 5000000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'New York', 2000000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Chicago', 1000000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'Boston', 3000000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Legal', 'Washington', 1500000, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 95000, '2020-01-15', 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 88000, '2021-03-22', 1);
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'r.brown@company.com', 75000, '2019-11-02', 2);
INSERT INTO employees VALUES (104, 'Alice', 'White', 'a.white@company.com', 92000, '2022-05-10', 4);
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'c.davis@company.com', 65000, '2023-08-14', 3);
INSERT INTO projects VALUES (10, 'Cloud Migration', '2024-01-01', '2024-12-31', 'Active', 101);
INSERT INTO projects VALUES (11, 'Brand Refresh', '2024-02-01', '2024-06-30', 'Planning', 103);
INSERT INTO projects VALUES (12, 'Audit 2024', '2024-01-01', '2024-04-01', 'Active', 104);
INSERT INTO projects VALUES (13, 'Recruitment Drive', '2024-03-01', '2024-09-01', 'Active', 105);
INSERT INTO project_tasks VALUES (501, 10, 'Setup staging environment', 1, 40);
INSERT INTO project_tasks VALUES (502, 10, 'Database schema migration', 2, 80);
INSERT INTO project_tasks VALUES (503, 11, 'Design new logo', 3, 20);
INSERT INTO project_tasks VALUES (504, 12, 'Prepare tax documents', 1, 120);
INSERT INTO employee_tasks VALUES (1001, 101, 501, '2024-01-02 09:00:00', '2024-01-05 17:00:00');
INSERT INTO employee_tasks VALUES (1002, 102, 502, '2024-01-06 09:00:00', '2024-01-20 17:00:00');
INSERT INTO employee_tasks VALUES (1003, 103, 503, '2024-02-05 10:00:00', '2024-02-10 16:00:00');
INSERT INTO project_assignments VALUES (10, 101, 'Lead Architect', '2024-01-01');
INSERT INTO project_assignments VALUES (10, 102, 'Senior Developer', '2024-01-01');
INSERT INTO project_assignments VALUES (11, 103, 'Marketing Lead', '2024-02-01');
INSERT INTO project_assignments VALUES (12, 104, 'Financial Analyst', '2024-01-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN duration_days INTEGER;
ALTER TABLE employee_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_tasks ADD COLUMN manager_approval_date DATE;
ALTER TABLE employee_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE employee_tasks ADD COLUMN verified_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;