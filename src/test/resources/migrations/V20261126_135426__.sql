DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    contract_type VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    bank_account_number VARCHAR(30),
    emergency_contact VARCHAR(100),
    ssn_hash VARCHAR(64)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER,
    budget_allocation NUMERIC(15, 2),
    client_name VARCHAR(100),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    due_date TIMESTAMP,
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status VARCHAR(20),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    notes TEXT,
    is_recurring BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    allocation_percentage NUMERIC(5, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    internal_ref_code VARCHAR(20),
    hourly_rate_override NUMERIC(10, 2),
    access_level VARCHAR(10)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT, UPDATE ON tasks TO team_lead;
GRANT SELECT ON projects TO team_lead;
GRANT SELECT ON employees TO team_lead;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_alias VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN kpi_goal_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN social_security_id_placeholder VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule_date DATE;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN review_interval_days INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(30);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary_text TEXT;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN building_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_weighting NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN architecture_diagram_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_submission_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_preferences VARCHAR(100);
ALTER TABLE tasks ADD COLUMN time_spent_on_admin_work NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN project_manager_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN task_completion_token VARCHAR(64);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE departments ADD COLUMN waste_management_vendor VARCHAR(100)