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
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    owner_id INT,
    FOREIGN KEY (owner_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    assigned_at TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    title VARCHAR(255),
    description TEXT,
    priority INT,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2500000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'MKT');
INSERT INTO projects (project_id, project_name, start_date, end_date, owner_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO project_members (membership_id, project_id, employee_id, role, assigned_at) VALUES (1, 1, 102, 'Lead Developer', '2023-02-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status, due_date, assigned_to) VALUES (5001, 1, 'Infrastructure Setup', 'Configure VPC and subnets', 1, 'In Progress', '2023-04-01', 102);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status, due_date, assigned_to) VALUES (5002, 1, 'Database Audit', 'Check existing constraints', 2, 'Pending', '2023-05-01', 101);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE TEXT;
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Backlog';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN regional_office_id INT;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_members ADD COLUMN specialty VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN hq_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_left INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_role_id INT;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN template_id INT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(18, 2);
ALTER TABLE project_members ADD COLUMN start_assignment DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN end_assignment DATE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_factor INT;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN benefits_package_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN wing_identifier VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE project_members ADD COLUMN primary_responsibility_area VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_debt_index INT;
ALTER TABLE project_members ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automation_script_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN emergency_evacuation_route VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_segmentation_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN primary_programming_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_subnet_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_impact_rating INT;
ALTER TABLE project_members ADD COLUMN hardware_access_rights VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_cycle_duration_days INT;
ALTER TABLE employees ADD COLUMN disciplinary_record_summary TEXT;
ALTER TABLE departments ADD COLUMN internet_service_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE project_members ADD COLUMN software_license_key_used VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_notes TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN physical_access_card_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_marketing_slogan VARCHAR(500);
ALTER TABLE project_members ADD COLUMN training_completion_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hardware_resource_requirements VARCHAR(500)