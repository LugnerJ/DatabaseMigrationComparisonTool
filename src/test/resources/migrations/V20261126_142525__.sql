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
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    head_employee_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    priority INT,
    status VARCHAR(50)
);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 75000.00, TRUE);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-06-15', 65000.00, TRUE);
INSERT INTO departments VALUES (10, 'Engineering', 'Building A', 1);
INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 10);
INSERT INTO project_members VALUES (1, 100, 1, 'Lead Engineer');
INSERT INTO project_tasks VALUES (1000, 100, 'Setup Server Infrastructure', 2, '2023-05-01 09:00:00', 1, 'Pending');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN current_manager_id INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_allocation_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN organization_tier INT;
ALTER TABLE departments ADD COLUMN requires_security_badge BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN deliverables_expected TEXT;
ALTER TABLE projects ADD COLUMN primary_vendor VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_man_hours_estimated INT;
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly INT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN start_date_on_project DATE;
ALTER TABLE project_members ADD COLUMN end_date_on_project DATE;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN assigned_cubicle_id VARCHAR(10);
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE project_members ADD COLUMN key_skills_utilized TEXT;
ALTER TABLE project_members ADD COLUMN project_contribution_score INT;
ALTER TABLE project_members ADD COLUMN security_clearance_granted DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_time_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_time_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependencies_task_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_approver_id INT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes_on_completion TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN;