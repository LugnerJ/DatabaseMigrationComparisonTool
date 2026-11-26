DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT manager_role TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, NOW(), TRUE);
INSERT INTO departments VALUES (2, 'Design', 'San Francisco', 250000.00, NOW(), TRUE);
INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 'Lead Engineer');
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000.00, 'Software Developer');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 'Active');
INSERT INTO projects VALUES (5002, 'Mobile App', '2023-06-01', '2024-06-01', 2, 101, 'Active');
INSERT INTO project_members (proj_id, emp_id, role, joined_date) VALUES (5001, 101, 'Manager', '2023-01-01');
INSERT INTO project_members (proj_id, emp_id, role, joined_date) VALUES (5001, 102, 'Developer', '2023-01-10');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, completed, estimated_hours) VALUES (5001, 'Setup DB', 102, '2023-02-01', TRUE, 20);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, completed, estimated_hours) VALUES (5001, 'Migrate Schema', 102, '2023-03-01', FALSE, 40);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, completed, estimated_hours) VALUES (5001, 'Unit Testing', 102, '2023-04-01', FALSE, 30);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, completed, estimated_hours) VALUES (5002, 'UI Mockups', 101, '2023-07-01', FALSE, 50);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, deadline, completed, estimated_hours) VALUES (5002, 'API Design', 101, '2023-08-01', FALSE, 60);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN status_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN;
ALTER TABLE projects ADD COLUMN access_key VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_salary NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN expertise_level INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_used INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN;
ALTER TABLE employees ADD COLUMN skills_array VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_list VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script TEXT;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN;
ALTER TABLE project_members ADD COLUMN last_checkin TIMESTAMP;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN bonus_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_members ADD COLUMN language_proficiency VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_count INTEGER;
ALTER TABLE project_members ADD COLUMN insurance_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_square_footage INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_no VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_time_hours INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN support_contract_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN ticket_system_ref VARCHAR(20);
ALTER TABLE project_members ADD COLUMN health_screening_date DATE;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(20)