DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 92000, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'HR');

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (101, 'Engineering', 'Building A', 500000, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (102, 'Human Resources', 'Building B', 150000, 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated) VALUES (1, 'Database Migration', '2024-01-01', '2024-12-31', 'IN_PROGRESS', 250000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated) VALUES (2, 'Cloud Transition', '2024-06-01', '2025-06-01', 'PLANNING', 400000);

INSERT INTO project_members (membership_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_members (membership_id, project_id, employee_id, role) VALUES (2, 1, 2, 'Developer');
INSERT INTO project_members (membership_id, project_id, employee_id, role) VALUES (3, 2, 2, 'Lead');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, completed, assigned_to) VALUES (1001, 1, 'Schema Design', 1, '2024-03-01 17:00:00', TRUE, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, completed, assigned_to) VALUES (1002, 1, 'Data Migration', 2, '2024-04-01 17:00:00', FALSE, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, completed, assigned_to) VALUES (1003, 2, 'Infrastructure Setup', 1, '2024-08-01 17:00:00', FALSE, 2);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE employees ALTER COLUMN seniority_level SET DEFAULT 'Mid-Level';
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN cost_center_id INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blockers_found BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN allocated_percentage INT DEFAULT 100;
ALTER TABLE project_members ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN business_hours_start TIME;
ALTER TABLE departments ADD COLUMN business_hours_end TIME;
ALTER TABLE departments ADD COLUMN security_clearance_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_protocol VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flags TEXT;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approved_by_id INT;
ALTER TABLE project_tasks ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN equipment_issued TEXT;
ALTER TABLE departments ADD COLUMN mailing_list_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN printer_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN conference_room_ids TEXT;
ALTER TABLE departments ADD COLUMN inventory_code_prefix VARCHAR(5);
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(15);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN issue_tracker_url TEXT;
ALTER TABLE projects ADD COLUMN environment_configuration TEXT;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE project_tasks ADD COLUMN performance_benchmark_id INT;
ALTER TABLE project_tasks ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sync_with_external_api BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN cloud_resource_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN memory_limit_mb INT;
ALTER TABLE project_tasks ADD COLUMN cpu_limit_cores INT;
ALTER TABLE project_tasks ADD COLUMN storage_limit_gb INT;
ALTER TABLE project_tasks ADD COLUMN network_bandwidth_mbps INT;
ALTER TABLE project_tasks ADD COLUMN backup_retention_days INT;
ALTER TABLE project_tasks ADD COLUMN failover_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_group_id INT;
ALTER TABLE project_tasks ADD COLUMN incident_priority_default VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN history_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10) DEFAULT '1.0';
ALTER TABLE project_tasks ADD COLUMN release_candidate_id VARCHAR(50)