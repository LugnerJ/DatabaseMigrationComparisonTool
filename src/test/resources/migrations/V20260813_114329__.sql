DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_logs (
    log_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    action_taken TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT ON tasks TO junior_dev;
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, years_of_experience) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 5);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, years_of_experience) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', 80000, '2021-03-22', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, deadline) VALUES (501, 101, 2, 'Setup Infrastructure', 'Prepare AWS environment', '2023-06-01 17:00:00+00');
INSERT INTO task_logs (log_id, task_id, action_taken, actor_id) VALUES (1001, 501, 'Created task for Bob', 1);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN est_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE task_logs ADD COLUMN comment_body TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_logs ADD COLUMN duration_minutes INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN status_code INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_logs ADD COLUMN device_info VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_status BOOLEAN;
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE projects ADD COLUMN project_charter_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(30);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE task_logs ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_logs ADD COLUMN geo_coordinates VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_grid_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_goal_description TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_logs ADD COLUMN system_message_key VARCHAR(100)