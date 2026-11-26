DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    birth_date DATE,
    address TEXT,
    city VARCHAR(50),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority INTEGER,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(dept_id),
    project_lead INTEGER REFERENCES employees(emp_id),
    notes TEXT,
    tags TEXT[],
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    hours_allocated NUMERIC(5, 2),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    difficulty_level INTEGER,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    priority_order INTEGER,
    milestone_name VARCHAR(100)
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
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(30);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sign_off_by INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN audit_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN p_l_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN sub_unit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN next_audit_date DATE;
ALTER TABLE departments ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_memo TEXT;
ALTER TABLE departments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN workflow_id INTEGER;
ALTER TABLE departments ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN display_color VARCHAR(10);
ALTER TABLE departments ADD COLUMN portal_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN fallback_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN holiday_calendar_id INTEGER;
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN logistics_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN db_schema_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN data_retention_days INTEGER;
ALTER TABLE departments ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cloud_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN backup_policy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE departments ADD COLUMN vendor_contact_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN procurement_tier VARCHAR(10);
ALTER TABLE departments ADD COLUMN support_hours_start TIME;
ALTER TABLE departments ADD COLUMN support_hours_end TIME;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN local_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN base_salary_range_min NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN base_salary_range_max NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN annual_bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN headcount_growth_target INTEGER;
ALTER TABLE departments ADD COLUMN training_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN travel_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN equipment_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN software_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN facilities_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN events_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN research_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN marketing_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN legal_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN miscellaneous_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN emergency_fund NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN reserve_capital NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN project_contingency_fund NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN quarterly_revenue_target NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN annual_revenue_target NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN profitability_goal_pct NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN customer_satisfaction_goal_pct NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN employee_retention_goal_pct NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN innovation_index_goal NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN diversity_index_pct NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN carbon_footprint_goal NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN accessibility_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN compliance_certification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN iso_standard_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN data_privacy_officer_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN data_processing_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN data_sovereignty_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN accessibility_compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN web_portal_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_wiki_link TEXT;
ALTER TABLE departments ADD COLUMN project_management_tool_url TEXT;
ALTER TABLE departments ADD COLUMN collaboration_channel_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_method VARCHAR(20)