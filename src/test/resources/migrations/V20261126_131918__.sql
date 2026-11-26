DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    start_date DATE,
    end_date DATE
);

CREATE TABLE company_metadata (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 500000.00, 'New York', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 250000.00, 'San Francisco', '2021-05-15');
INSERT INTO departments (name, budget, location, established_date) VALUES ('HR', 100000.00, 'Chicago', '2019-10-20');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000);

INSERT INTO projects (project_name, start_date, end_date, priority) VALUES ('Migration A', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority) VALUES ('Optimization B', '2023-06-01', '2023-09-01', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, status) VALUES (1, 'Database Schema Design', 1, 40, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, status) VALUES (1, 'API Implementation', 2, 80, 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, status) VALUES (2, 'Query Refactoring', 2, 20, 'Completed');

INSERT INTO project_assignments (project_id, employee_id, role_name, start_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_name, start_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_name, start_date) VALUES (2, 2, 'Lead', '2023-06-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-002' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-003' WHERE name = 'HR';

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET seniority_level = 'Mid-level' WHERE salary <= 90000;

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_name = 'Migration A';
UPDATE projects SET client_name = 'Beta Inc' WHERE project_name = 'Optimization B';

UPDATE project_tasks SET priority_weight = 10 WHERE status = 'In Progress';
UPDATE project_tasks SET priority_weight = 5 WHERE status = 'Pending';
UPDATE project_tasks SET priority_weight = 15 WHERE status = 'Completed';

ALTER TABLE company_metadata ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_metadata ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO company_metadata (meta_key, meta_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('contact_email', 'admin@company.com');

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;

UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 3 WHERE name = 'HR';

ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_description = 'Database Schema Design';
UPDATE project_tasks SET due_date = '2023-11-30' WHERE task_description = 'API Implementation';
UPDATE project_tasks SET due_date = '2023-08-31' WHERE task_description = 'Query Refactoring';

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;

UPDATE departments SET floor_number = 5 WHERE name = 'Engineering';
UPDATE departments SET floor_number = 2 WHERE name = 'Marketing';
UPDATE departments SET floor_number = 1 WHERE name = 'HR';

ALTER TABLE projects ADD COLUMN category VARCHAR(100);

UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Migration A';
UPDATE projects SET category = 'Research' WHERE project_name = 'Optimization B';

ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10, 2);

UPDATE project_assignments SET cost_rate = 150.00 WHERE role_name = 'Lead';
UPDATE project_assignments SET cost_rate = 100.00 WHERE role_name = 'Developer';

ALTER TABLE employees ADD COLUMN skills TEXT;

UPDATE employees SET skills = 'SQL, Java, Python' WHERE first_name = 'Alice';
UPDATE employees SET skills = 'SQL, C#' WHERE first_name = 'Bob';
UPDATE employees SET skills = 'Communication, Excel' WHERE first_name = 'Charlie';

ALTER TABLE departments ADD COLUMN description TEXT;

UPDATE departments SET description = 'Core platform engineering team.' WHERE name = 'Engineering';
UPDATE departments SET description = 'All marketing and branding activities.' WHERE name = 'Marketing';
UPDATE departments SET description = 'People operations.' WHERE name = 'HR';

ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);

UPDATE projects SET department_id = 1 WHERE project_name = 'Migration A';
UPDATE projects SET department_id = 1 WHERE project_name = 'Optimization B';

ALTER TABLE project_tasks ADD COLUMN comments TEXT;

UPDATE project_tasks SET comments = 'Complex refactoring required.' WHERE task_description = 'Database Schema Design';
UPDATE project_tasks SET comments = 'Waiting for dependencies.' WHERE task_description = 'API Implementation';
UPDATE project_tasks SET comments = 'Performance boost noted.' WHERE task_description = 'Query Refactoring';

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);

ALTER TABLE company_metadata ADD COLUMN is_readonly BOOLEAN DEFAULT FALSE;

INSERT INTO company_metadata (meta_key, meta_value) VALUES ('max_employees', '500');

ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);

UPDATE projects SET owner_id = 1 WHERE project_name = 'Migration A';
UPDATE projects SET owner_id = 2 WHERE project_name = 'Optimization B';

ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

UPDATE departments SET is_remote_friendly = FALSE WHERE name = 'Engineering';

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN notes TEXT;

ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);

UPDATE project_tasks SET complexity_level = 'High' WHERE estimated_hours > 50;
UPDATE project_tasks SET complexity_level = 'Medium' WHERE estimated_hours BETWEEN 21 AND 50;
UPDATE project_tasks SET complexity_level = 'Low' WHERE estimated_hours <= 20;

ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';

ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);

UPDATE employees SET hourly_rate = salary / 2000;

ALTER TABLE departments ADD COLUMN region VARCHAR(50);

UPDATE departments SET region = 'North America';

ALTER TABLE projects ADD COLUMN objective TEXT;

UPDATE projects SET objective = 'Modernize legacy system' WHERE project_name = 'Migration A';
UPDATE projects SET objective = 'Reduce latency' WHERE project_name = 'Optimization B';

ALTER TABLE company_metadata ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_blocked = TRUE WHERE status = 'Pending' AND task_description = 'API Implementation';

ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE project_assignments SET hours_allocated = 100 WHERE role_name = 'Lead';
UPDATE project_assignments SET hours_allocated = 50 WHERE role_name = 'Developer';

ALTER TABLE employees ADD COLUMN languages VARCHAR(255);

UPDATE employees SET languages = 'English, Spanish';

ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);

UPDATE departments SET building_code = 'B-100';

ALTER TABLE projects ADD COLUMN tags VARCHAR(255);

UPDATE projects SET tags = 'Core, Infrastructure';

ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);

UPDATE project_tasks SET tags = 'Refactor, Optimization';

ALTER TABLE company_metadata ADD COLUMN last_backup_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);

UPDATE employees SET employment_type = 'Full-time';

ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET is_active = TRUE;

ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);

UPDATE projects SET visibility = 'Public';

ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);

UPDATE project_assignments SET shift_pattern = 'Day shift';

ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);

UPDATE employees SET bonus_percentage = 10.00;

ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;

UPDATE departments SET head_count_limit = 50;

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);

UPDATE projects SET risk_level = 'Low';

ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;

UPDATE project_tasks SET feedback_score = 5;

ALTER TABLE company_metadata ADD COLUMN api_key_expiry DATE;

ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);

UPDATE project_assignments SET access_level = 'Editor';

ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);

ALTER TABLE company_metadata ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE project_assignments ADD COLUMN location_override VARCHAR(50);

ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);

UPDATE projects SET business_unit = 'IT Ops';

ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);

UPDATE departments SET cost_center_id = 'CC-001';

ALTER TABLE project_tasks ADD COLUMN audit_log_ref VARCHAR(50);

ALTER TABLE company_metadata ADD COLUMN logging_level VARCHAR(20);

UPDATE company_metadata SET logging_level = 'INFO';

ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN active_status_code VARCHAR(10);

UPDATE project_assignments SET active_status_code = 'ACTV';

ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

UPDATE projects SET target_market = 'Enterprise';

ALTER TABLE project_tasks ADD COLUMN priority_score NUMERIC(5, 2);

UPDATE project_tasks SET priority_score = 1.00;

ALTER TABLE company_metadata ADD COLUMN theme_color VARCHAR(10);

UPDATE company_metadata SET theme_color = '#000000';

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;

ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN completed_timestamp TIMESTAMP;

UPDATE project_tasks SET completed_timestamp = CURRENT_TIMESTAMP WHERE status = 'Completed';

ALTER TABLE company_metadata ADD COLUMN contact_phone VARCHAR(20);

ALTER TABLE employees ADD COLUMN home_address TEXT;

ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP;

ALTER TABLE projects ADD COLUMN project_summary TEXT;

ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;

ALTER TABLE company_metadata ADD COLUMN server_cluster_id VARCHAR(20);

ALTER TABLE employees ADD COLUMN passport_info VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN user_group_id INTEGER;

ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);

UPDATE projects SET project_phase = 'Execution';

ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);

UPDATE project_tasks SET version_number = '1.0';

ALTER TABLE company_metadata ADD COLUMN session_timeout_seconds INTEGER;

UPDATE company_metadata SET session_timeout_seconds = 3600;

ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);

UPDATE project_assignments SET security_clearance = 'Basic';

ALTER TABLE projects ADD COLUMN phase_start_date DATE;

ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);

UPDATE project_tasks SET estimated_cost = 500.00;

ALTER TABLE company_metadata ADD COLUMN system_timezone VARCHAR(50);

UPDATE company_metadata SET system_timezone = 'UTC';

ALTER TABLE employees ADD COLUMN gender VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);

UPDATE project_tasks SET task_category = 'General';

ALTER TABLE company_metadata ADD COLUMN allow_guest_access BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);

UPDATE project_tasks SET verification_status = 'Pending';

ALTER TABLE company_metadata ADD COLUMN enable_email_notifications BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;

ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);

UPDATE projects SET quality_standard = 'ISO-9001';

ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);

UPDATE project_tasks SET effort_estimate_days = 5.0;

ALTER TABLE company_metadata ADD COLUMN portal_url VARCHAR(500);

ALTER TABLE employees ADD COLUMN last_promotion_date DATE;

ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);

UPDATE projects SET funding_source = 'Company Internal';

ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;

ALTER TABLE company_metadata ADD COLUMN default_language VARCHAR(10);

UPDATE company_metadata SET default_language = 'en';

ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN project_percentage_allocation INTEGER;

UPDATE project_assignments SET project_percentage_allocation = 100;

ALTER TABLE projects ADD COLUMN project_owner_name VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;

ALTER TABLE company_metadata ADD COLUMN max_upload_size_mb INTEGER;

UPDATE company_metadata SET max_upload_size_mb = 10;

ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;

ALTER TABLE projects ADD COLUMN phase_end_date DATE;

ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE company_metadata ADD COLUMN ssl_certificate_expiry DATE;

ALTER TABLE employees ADD COLUMN job_grade INTEGER;

UPDATE employees SET job_grade = 1;

ALTER TABLE project_assignments ADD COLUMN role_seniority VARCHAR(20);

UPDATE project_assignments SET role_seniority = 'Junior';

ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE company_metadata ADD COLUMN data_retention_days INTEGER;

UPDATE company_metadata SET data_retention_days = 365;

ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN primary_responsibility TEXT;

ALTER TABLE projects ADD COLUMN milestone_count INTEGER;

UPDATE projects SET milestone_count = 0;

ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;

ALTER TABLE company_metadata ADD COLUMN contact_department VARCHAR(100);

UPDATE company_metadata SET contact_department = 'Admin';

ALTER TABLE employees ADD COLUMN time_zone_preference VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN notes_internal TEXT;

ALTER TABLE projects ADD COLUMN client_contact_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);

ALTER TABLE company_metadata ADD COLUMN environment_color VARCHAR(10);

UPDATE company_metadata SET environment_color = '#FFFFFF';

ALTER TABLE employees ADD COLUMN office_desk_location VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;

UPDATE project_assignments SET utilization_percentage = 100;

ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN task_impact_score INTEGER;

UPDATE project_tasks SET task_impact_score = 1;

ALTER TABLE company_metadata ADD COLUMN database_engine_version VARCHAR(20);

UPDATE company_metadata SET database_engine_version = '16.0';

ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;

ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);

UPDATE projects SET deployment_frequency = 'Weekly';

ALTER TABLE project_tasks ADD COLUMN task_priority_label VARCHAR(20);

UPDATE project_tasks SET task_priority_label = 'Standard';

ALTER TABLE company_metadata ADD COLUMN allow_multi_factor_auth BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

ALTER TABLE project_assignments ADD COLUMN hours_worked_total INTEGER;

UPDATE project_assignments SET hours_worked_total = 0;

ALTER TABLE projects ADD COLUMN project_health_status VARCHAR(20);

UPDATE projects SET project_health_status = 'Green';

ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;

UPDATE project_tasks SET complexity_points = 1;

ALTER TABLE company_metadata ADD COLUMN geo_location_id VARCHAR(20);

UPDATE company_metadata SET geo_location_id = 'US-EAST';