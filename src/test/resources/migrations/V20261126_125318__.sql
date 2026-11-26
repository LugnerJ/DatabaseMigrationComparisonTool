DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INT
);
CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    description TEXT,
    documentation_url VARCHAR(500),
    internal_notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    assigned_date DATE,
    due_date DATE,
    completion_percentage INT
);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 'MKT');
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (101, 'Data Migration', 50000, '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, budget, start_date, priority_level) VALUES (102, 'Cloud Transition', 75000, '2023-02-15', 2);
INSERT INTO project_details (project_id, description, internal_notes) VALUES (101, 'Migrating on-prem to cloud', 'Must be completed by Q3');
INSERT INTO project_details (project_id, description, internal_notes) VALUES (102, 'Upgrading servers', 'High priority security task');
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (1, 101, 'Schema Design', 'IN_PROGRESS', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (2, 101, 'Data Scrubbing', 'PENDING', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours) VALUES (3, 102, 'Security Hardening', 'NOT_STARTED', 120);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
GRANT SELECT ON project_assignments TO junior_developer;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_pct INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE project_details ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_details ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN complexity_score INT DEFAULT 5;
ALTER TABLE departments ADD COLUMN head_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_details ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_assignments ADD COLUMN reassignable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE project_details ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN error_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20) DEFAULT 'FULL_TIME';
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_details ADD COLUMN summary_text TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN time_logged_minutes INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_service INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE project_details ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN task_quality_rating INT;
ALTER TABLE departments ADD COLUMN fiscal_year_start INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN status_code INT;
ALTER TABLE project_details ADD COLUMN storage_path VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN risk_level INT;
ALTER TABLE project_assignments ADD COLUMN internal_reviewer_id INT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_details ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_to_company NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN annual_maintenance_cost NUMERIC(15, 2);
ALTER TABLE project_details ADD COLUMN data_retention_days INT;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN worker_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_details ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN final_approval_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_details ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN manager_comment_id INT;
ALTER TABLE departments ADD COLUMN work_hours_start TIME;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN governance_level INT;
ALTER TABLE project_details ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INT;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN work_hours_end TIME;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_details ADD COLUMN compliance_officer_id INT;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN meeting_room_id INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN project_theme VARCHAR(100);
ALTER TABLE project_details ADD COLUMN server_cluster_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE project_assignments ADD COLUMN project_milestone_id INT;
ALTER TABLE departments ADD COLUMN security_zone_id INT;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN project_owner_id INT;
ALTER TABLE project_details ADD COLUMN database_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN developer_id INT;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_details ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_id INT;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN reporting_period INT;
ALTER TABLE project_details ADD COLUMN hardware_uuid VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE project_assignments ADD COLUMN billing_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN organizational_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE project_details ADD COLUMN system_criticality INT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN DEFAULT FALSE