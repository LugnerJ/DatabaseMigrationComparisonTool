DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Building A', 150000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Senior Dev');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 75000.00, 'Junior Dev');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 65000.00, 'Coordinator');
INSERT INTO projects (project_id, name, start_date, end_date, priority, manager_id, status, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 'In Progress', 'Migrate on-prem servers to AWS');
INSERT INTO projects (project_id, name, start_date, end_date, priority, manager_id, status, description) VALUES (2, 'Q4 Campaign', '2023-09-01', '2023-11-30', 2, 103, 'Planned', 'Marketing blast for holiday season');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, priority, estimated_hours) VALUES (1, 1, 'Analyze Infrastructure', 'Scan all current VMs', 102, '2023-02-15 17:00:00', 1, 40);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, priority, estimated_hours) VALUES (2, 1, 'Setup VPC', 'Configure network rules', 101, '2023-03-01 17:00:00', 1, 20);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, priority, estimated_hours) VALUES (3, 2, 'Design Banners', 'Prepare creative assets', 103, '2023-09-15 17:00:00', 2, 10);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 1, 102, 'Infrastructure Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (3, 2, 103, 'Campaign Manager');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 102, 'Found 50 servers in total.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1, 101, 'Looks good, start drafting the plan.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 3, 103, 'Initial drafts are ready.');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN total_spend NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20) DEFAULT 'Low';
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_notes TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE tasks ADD COLUMN log_file_url TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN soft_deadline DATE;
ALTER TABLE projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN storage_unit_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN remote_access_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN accessibility_compliant BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE projects ADD COLUMN custom_tags TEXT;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10)