DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS analyst_user;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address TEXT,
    emergency_contact VARCHAR(100),
    tax_id VARCHAR(50),
    notes TEXT,
    metadata_info TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2);

INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (project_name, department_id, status, priority) VALUES ('Brand Refresh', 2, 'Planning', 2);

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Initial Infrastructure', '2024-12-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Database Migration', '2025-01-15');

INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 2, 'Creative Director', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN weight_factor INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN verified_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN extra_comment TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN automated_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_notified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_milestones ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active_branch BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_milestones ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_ts TIMESTAMP;
ALTER TABLE departments ADD COLUMN primary_hub_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_color_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_website_url TEXT;
ALTER TABLE employees ADD COLUMN social_security_number_masked VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN parent_project_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN temporary_access_duration_days INTEGER;
ALTER TABLE departments ADD COLUMN legacy_department_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_publicly_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN primary_mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN milestone_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN project_summary TEXT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN quality_assurance_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_audit_date DATE;
ALTER TABLE project_milestones ADD COLUMN audit_trail_info TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_utilization_percent INTEGER;
ALTER TABLE departments ADD COLUMN budget_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN contingency_plan_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_review_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE employees ADD COLUMN home_office_allowance_amount NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_scope_doc_path TEXT;
ALTER TABLE project_milestones ADD COLUMN impact_area_description TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_return_date DATE;
ALTER TABLE departments ADD COLUMN sub_unit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_charter_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN follow_up_action_item_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_access_vpn_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN milestone_priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_access_expiry_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN reporting_manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_updated_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN project_wiki_link TEXT;
ALTER TABLE project_milestones ADD COLUMN progress_snapshot_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_kpi_target_met BOOLEAN;