DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    department_head BOOLEAN DEFAULT FALSE,
    years_of_experience INT,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocation INT,
    priority_level INT,
    description TEXT,
    owner_id INT REFERENCES employees(emp_id),
    department_id INT REFERENCES departments(dept_id),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, budget, location, manager_name) VALUES (1, 'Engineering', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (dept_id, dept_name, budget, location, manager_name) VALUES (2, 'Marketing', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO departments (dept_id, dept_name, budget, location, manager_name) VALUES (3, 'HR', 100000.00, 'Building C', 'Charlie Brown');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 'Lead Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 'Backend Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title) VALUES (103, 2, 'Mike', 'Ross', 'mike.ross@corp.com', 'Marketing Specialist');

INSERT INTO projects (project_id, project_name, status, owner_id, department_id) VALUES (1001, 'Cloud Migration', 'In Progress', 101, 1);
INSERT INTO projects (project_id, project_name, status, owner_id, department_id) VALUES (1002, 'Brand Campaign', 'Planning', 103, 2);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, completion_percentage) VALUES (5001, 1001, 102, 'Setup Kubernetes cluster', 50);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, completion_percentage) VALUES (5002, 1001, 101, 'Define VPC architecture', 100);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, completion_percentage) VALUES (5003, 1002, 103, 'Create marketing assets', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE departments ADD COLUMN building_access_level INT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_unit_id INT;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN marketing_budget_allocation INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_level INT;
ALTER TABLE departments ADD COLUMN security_clearance_req INT;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_rating INT;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN head_count_quota INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_week_number INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE projects ADD COLUMN documentation_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_space_sqm NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN issue_severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node VARCHAR(50);