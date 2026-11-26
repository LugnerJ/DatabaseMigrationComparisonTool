DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    middle_name VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    budget_allocated INTEGER,
    milestone_count INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    complexity_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE,
    weekly_hours INTEGER,
    is_lead BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Tokyo', 300000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (101, 'John', 'Doe', 'john@company.com', 1, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (103, 'Bob', 'Johnson', 'bob@company.com', 2, 'Recruiter');

INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (1, 'Cloud Migration', 'Active', 101);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (2, 'Website Redesign', 'Planning', 101);

INSERT INTO tasks (task_id, project_id, task_name, complexity_level) VALUES (1001, 1, 'Setup AWS', 5);
INSERT INTO tasks (task_id, project_id, task_name, complexity_level) VALUES (1002, 1, 'Database Migration', 8);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (501, 1, 102, 'Lead Developer');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN badge_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN fitness_membership_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_review_score INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN mentoring_status BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN secondary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN document_link TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN q1_goal_achievement INTEGER;
ALTER TABLE projects ADD COLUMN q2_goal_achievement INTEGER;
ALTER TABLE projects ADD COLUMN q3_goal_achievement INTEGER;
ALTER TABLE projects ADD COLUMN q4_goal_achievement INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN api_key_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE tasks ADD COLUMN testing_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_pipeline_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN code_review_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN dev_ops_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE tasks ADD COLUMN monitoring_alert_threshold INTEGER;
ALTER TABLE tasks ADD COLUMN auto_scaling_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN cache_strategy VARCHAR(50);
ALTER TABLE tasks ADD COLUMN database_schema_version VARCHAR(10);
ALTER TABLE tasks ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN traffic_load_expected INTEGER;
ALTER TABLE tasks ADD COLUMN latency_tolerance_ms INTEGER;
ALTER TABLE tasks ADD COLUMN redundancy_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN vendor_support_contact VARCHAR(100);