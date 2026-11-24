DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_1;
DROP USER IF EXISTS report_user_1;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    job_level INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(emp_id),
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocated_percentage INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_category VARCHAR(100)
);

CREATE USER service_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_1;

GRANT SELECT ON departments TO report_user_1;
GRANT SELECT ON employees TO report_user_1;
GRANT SELECT ON projects TO report_user_1;
GRANT SELECT ON project_members TO report_user_1;
GRANT SELECT ON project_tasks TO report_user_1;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 'SAL-002', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building A', 'HR-003', TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1, '2020-01-15', 5, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 72000, 1, '2021-03-22', 4, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 65000, 2, '2019-11-01', 3, 'Active');

INSERT INTO projects VALUES (1001, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 1, 101, TRUE, 'Global Corp');
INSERT INTO projects VALUES (1002, 'Internal Audit', 'Annual security audit', '2023-06-01', '2023-09-01', 2, 103, FALSE, 'Internal');

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup VPC', 101, '2023-02-01 17:00:00', TRUE, 40, 35, 'Infrastructure');
INSERT INTO project_tasks VALUES (5002, 1001, 'Migrate DB', 102, '2023-04-01 17:00:00', FALSE, 120, 50, 'Database');
INSERT INTO project_tasks VALUES (5003, 1002, 'Security Review', 103, '2023-07-01 17:00:00', FALSE, 20, 0, 'Security');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN is_billable SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN task_category SET DEFAULT 'General';
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE projects ADD COLUMN phase_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE employees ADD COLUMN passport_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE departments ADD COLUMN is_corporate BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade INT;
ALTER TABLE project_members ADD COLUMN daily_rate NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN total_forecast_hours INT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sector_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_members ADD COLUMN project_access_level INT;
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(50);
ALTER TABLE project_members ADD COLUMN task_authorization_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE project_members ADD COLUMN project_mentor_id INT;