DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INT,
    department_id INT REFERENCES departments(id),
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    assigned_to INT REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN head_employee_id INT REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocated INT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_trail_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN public_facing_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_reference_code VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_balance_days INT;
ALTER TABLE projects ADD COLUMN maintenance_cycle_months INT;
ALTER TABLE departments ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_entry_id INT;
ALTER TABLE employees ADD COLUMN disciplinary_note_text TEXT;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN cross_department_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_stub VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_id_reference VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_plan_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_variance_percentage INT;
ALTER TABLE employees ADD COLUMN mentor_id INT REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN environmental_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_id INT;
ALTER TABLE employees ADD COLUMN current_contract_end_date DATE;
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN critical_path_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list_text TEXT;
ALTER TABLE departments ADD COLUMN regional_director_id INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN environmental_impact_rating INT;
ALTER TABLE departments ADD COLUMN cost_allocation_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_requirements_text TEXT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INT REFERENCES employees(id);