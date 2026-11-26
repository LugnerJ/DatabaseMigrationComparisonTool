DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    head_employee_id INT REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    department_id INT REFERENCES company_departments(department_id),
    status_code VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INT,
    assigned_to INT REFERENCES employees(employee_id),
    completion_percentage INT DEFAULT 0
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON company_departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 72000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'David', 'Miller', 'david@example.com', '2022-07-10', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Eve', 'Davis', 'eve@example.com', '2023-01-20', 78000.00);
INSERT INTO company_departments (department_id, department_name, location_code, budget_allocation, head_employee_id) VALUES (101, 'Engineering', 'NYC-01', 500000.00, 3);
INSERT INTO company_departments (department_id, department_name, location_code, budget_allocation, head_employee_id) VALUES (102, 'Marketing', 'SF-02', 300000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, department_id, status_code) VALUES (5001, 'Alpha', '2023-01-01', '2023-12-31', 101, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, deadline, department_id, status_code) VALUES (5002, 'Beta', '2023-02-15', '2024-02-14', 102, 'PLANNING');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, assigned_date) VALUES (1, 5001, 1, 'Lead', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, assigned_date) VALUES (2, 5001, 2, 'Developer', '2023-01-06');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, assigned_date) VALUES (3, 5002, 3, 'Manager', '2023-02-20');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_to, completion_percentage) VALUES (10001, 5001, 'Setup environment', 1, 2, 100);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_to, completion_percentage) VALUES (10002, 5001, 'Database schema', 2, 2, 50);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_to, completion_percentage) VALUES (10003, 5002, 'Market research', 1, 1, 20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE company_departments ADD COLUMN floor_level INT;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(20, 2);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE company_departments ADD COLUMN regional_office BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN parent_department_id INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE company_departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN capacity_limit INT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(255)