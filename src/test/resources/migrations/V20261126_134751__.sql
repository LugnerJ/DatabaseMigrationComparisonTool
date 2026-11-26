DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    performance_score INTEGER,
    office_room VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    owner_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_index INTEGER
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;

GRANT SELECT, INSERT, UPDATE ON tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_lead;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_lead;
GRANT SELECT ON employees TO project_lead;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_notes TEXT;

ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE tasks ADD COLUMN review_comments TEXT;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN hourly_rate INTEGER;
ALTER TABLE tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE departments ADD COLUMN supply_vendor VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);

ALTER TABLE task_assignments ADD COLUMN workload_factor NUMERIC(3, 2);
ALTER TABLE task_assignments ADD COLUMN override_access_level VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN task_specific_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN weekly_capacity_percentage INTEGER;
ALTER TABLE task_assignments ADD COLUMN vacation_overlap_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN training_module_id INTEGER;

ALTER TABLE project_members ADD COLUMN resource_allocation_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE project_members ADD COLUMN remote_hardware_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN project_participation_rate INTEGER;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN department_override_id INTEGER;
ALTER TABLE project_members ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_members ADD COLUMN communication_tool_id VARCHAR(50)