DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_allocated INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, tasks, task_comments, project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks, task_comments, project_assignments TO developer_role;

INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'Design', 'Building B', 'DES-001');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 90000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 2, 75000.00);
INSERT INTO projects (project_id, project_name, status, priority) VALUES (101, 'Alpha Migration', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, status, priority) VALUES (102, 'Beta UI Refresh', 'Planned', 2);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1001, 101, 'Database Schema Setup', 1, 40);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1002, 102, 'Wireframe Design', 2, 20);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN annual_revenue_target NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE departments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN secondary_resource_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_year INTEGER;
ALTER TABLE tasks ADD COLUMN task_type_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE projects ADD COLUMN backup_server_id INTEGER;
ALTER TABLE tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level_override INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_status BOOLEAN;
ALTER TABLE projects ADD COLUMN project_owner_org VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restriction_notes TEXT;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level_rating INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score_aggregate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN has_security_badge BOOLEAN;
ALTER TABLE projects ADD COLUMN resource_allocation_method VARCHAR(30);
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE projects ADD COLUMN project_type_descriptor VARCHAR(50);
ALTER TABLE tasks ADD COLUMN peer_review_deadline TIMESTAMP;
ALTER TABLE employees ADD COLUMN manager_reporting_line_id INTEGER;
ALTER TABLE projects ADD COLUMN feasibility_study_date DATE;
ALTER TABLE tasks ADD COLUMN ticket_system_reference VARCHAR(50)