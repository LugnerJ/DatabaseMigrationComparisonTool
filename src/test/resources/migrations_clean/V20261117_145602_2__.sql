DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_to INT,
    priority INT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (1, 'Engineering', 'Building A', 101);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (2, 'Human Resources', 'Building B', 102);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (3, 'Marketing', 'Building C', 103);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (4, 'Sales', 'Building D', 104);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (5, 'Finance', 'Building E', 105);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, job_title, department_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 95000.00, TRUE, 'Manager', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, job_title, department_id) VALUES (102, 'Bob', 'Johnson', 'bob.johnson@company.com', '2019-03-22', 88000.00, TRUE, 'Recruiter', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, job_title, department_id) VALUES (103, 'Charlie', 'Davis', 'charlie.davis@company.com', '2021-05-10', 75000.00, TRUE, 'Specialist', 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, job_title, department_id) VALUES (104, 'Diana', 'Miller', 'diana.miller@company.com', '2018-08-30', 82000.00, TRUE, 'Director', 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, active, job_title, department_id) VALUES (105, 'Edward', 'Wilson', 'edward.wilson@company.com', '2022-02-14', 92000.00, TRUE, 'Accountant', 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (1, 'Alpha Project', '2023-01-01', '2023-12-31', 500000.00, 'Ongoing');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (2, 'Beta Project', '2023-06-01', '2024-06-01', 750000.00, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (3, 'Gamma Project', '2023-02-15', '2023-08-15', 250000.00, 'Finished');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline, is_completed, estimated_hours) VALUES (1, 1, 'Architecture Design', 101, 1, '2023-03-01', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline, is_completed, estimated_hours) VALUES (2, 1, 'Database Schema', 101, 2, '2023-04-01', TRUE, 60);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline, is_completed, estimated_hours) VALUES (3, 2, 'Market Research', 103, 1, '2023-07-01', FALSE, 120);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline, is_completed, estimated_hours) VALUES (4, 3, 'Initial Audit', 105, 3, '2023-05-01', TRUE, 30);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline, is_completed, estimated_hours) VALUES (5, 2, 'Prototype Dev', 101, 2, '2023-10-01', FALSE, 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE employees ADD COLUMN internal_ip_address VARCHAR(15);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN project_lead INT;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN meeting_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_charter_doc_id INT;
ALTER TABLE projects ADD COLUMN is_agile BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_length_days INT;
ALTER TABLE projects ADD COLUMN q_target_quarter VARCHAR(5);
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN subtask_of INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environmental_impact_score INT;
ALTER TABLE project_tasks ADD COLUMN sustainability_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INT;
ALTER TABLE project_tasks ADD COLUMN log_entry_id INT;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cloud_resource_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN head_count_target INT;
ALTER TABLE departments ADD COLUMN internal_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN has_security_guard BOOLEAN;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INT;
ALTER TABLE departments ADD COLUMN floor_access_key VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(50);
ALTER TABLE departments ADD COLUMN monthly_utility_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_id INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_open_floor_plan BOOLEAN;
ALTER TABLE departments ADD COLUMN cafeteria_access_level INT;
ALTER TABLE departments ADD COLUMN has_meeting_rooms BOOLEAN;
ALTER TABLE departments ADD COLUMN meeting_room_count INT;
ALTER TABLE departments ADD COLUMN parking_lot_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiber_optic_available BOOLEAN;