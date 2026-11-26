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
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_allocated_hours INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    priority INT,
    completed BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(10, 2)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (1, 'Engineering', 'Building A', 500000.00, 101);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (2, 'Marketing', 'Building B', 250000.00, 102);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (3, 'HR', 'Building A', 100000.00, 103);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 95000.00, TRUE, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2019-03-22', 85000.00, TRUE, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2021-06-01', 75000.00, TRUE, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, total_allocated_hours) VALUES (501, 'Data Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, total_allocated_hours) VALUES (502, 'Cloud Transition', '2023-06-01', '2024-06-01', 'PLANNED', 2000);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, completed, estimated_cost) VALUES (9001, 501, 'Database Cleanup', 101, '2023-05-15', 1, FALSE, 500.00);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, completed, estimated_cost) VALUES (9002, 501, 'Schema Mapping', 101, '2023-06-20', 2, FALSE, 1200.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN created_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated_per_week INT;
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INT;
ALTER TABLE project_members ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_hours_start TIME;
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_id INT;
ALTER TABLE departments ADD COLUMN building_capacity INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE project_members ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_level INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fire_safety_zone VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN performance_rating INT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN performance_goals TEXT;
ALTER TABLE project_members ADD COLUMN certification_acquired BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE departments ADD COLUMN supply_vendor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);