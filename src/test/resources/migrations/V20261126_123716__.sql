DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_id TEXT UNIQUE,
    founded_date DATE,
    industry TEXT,
    headquarters_city TEXT,
    employee_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    registration_number TEXT,
    notes TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    manager_name TEXT,
    budget NUMERIC(15, 2),
    location_code TEXT,
    floor_number INTEGER,
    office_size_sqft INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    phone_number TEXT,
    hire_date DATE,
    job_title TEXT,
    salary INTEGER,
    department_role TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    address_line_1 TEXT,
    address_line_2 TEXT,
    postal_code TEXT,
    country_code TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    social_security_number_hash TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    status_code TEXT,
    client_name TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference_id TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to_emp_id INTEGER REFERENCES employee_details(emp_id),
    deadline DATE,
    status TEXT,
    difficulty_rating INTEGER,
    notes TEXT,
    created_by_user TEXT,
    estimated_duration_hours INTEGER
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO companies (name, tax_id, industry) VALUES ('Global Corp', 'TX-9988', 'Technology');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employee_details (first_name, last_name, email, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 'Lead Engineer');
INSERT INTO employee_details (first_name, last_name, email, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Manager');
INSERT INTO projects (project_id, project_name, status_code, budget_allocated) VALUES (1, 'Migration V1', 'IN_PROGRESS', 10000.00);
INSERT INTO projects (project_id, project_name, status_code, budget_allocated) VALUES (2, 'Migration V2', 'PLANNED', 15000.00);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Project Manager');
INSERT INTO project_tasks (project_id, task_name, status, difficulty_rating) VALUES (1, 'Setup DB', 'DONE', 5);
INSERT INTO project_tasks (project_id, task_name, status, difficulty_rating) VALUES (1, 'Configure Access', 'DONE', 3);
INSERT INTO project_tasks (project_id, task_name, status, difficulty_rating) VALUES (2, 'Migrate Data', 'PENDING', 8);

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employee_details ADD COLUMN status_flags TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE companies ADD COLUMN region_code TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE employee_details ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE companies ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employee_details ADD COLUMN certification_level TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE companies ADD COLUMN incorporation_country TEXT;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE employee_details ADD COLUMN visa_status TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE employee_details ADD COLUMN direct_report_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE companies ADD COLUMN office_address TEXT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN work_type TEXT;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employee_details ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE companies ADD COLUMN vat_number TEXT;
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE employee_details ADD COLUMN office_seat_number TEXT;
ALTER TABLE projects ADD COLUMN client_contact_info TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE companies ADD COLUMN stock_symbol TEXT;
ALTER TABLE departments ADD COLUMN legacy_system_id TEXT;
ALTER TABLE employee_details ADD COLUMN emergency_contact_relationship TEXT;
ALTER TABLE projects ADD COLUMN project_owner_name TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE companies ADD COLUMN fiscal_year_end TEXT;
ALTER TABLE departments ADD COLUMN is_satellite_office BOOLEAN;
ALTER TABLE employee_details ADD COLUMN gender_identity TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE companies ADD COLUMN board_members_list TEXT;
ALTER TABLE departments ADD COLUMN access_key TEXT;
ALTER TABLE employee_details ADD COLUMN language_preference TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE companies ADD COLUMN global_hq_location TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address TEXT;
ALTER TABLE employee_details ADD COLUMN time_zone_offset TEXT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE companies ADD COLUMN business_type TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE companies ADD COLUMN annual_report_url TEXT;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE employee_details ADD COLUMN equipment_id TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE companies ADD COLUMN support_phone_number TEXT;
ALTER TABLE departments ADD COLUMN department_color_code TEXT;
ALTER TABLE employee_details ADD COLUMN badge_number TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE companies ADD COLUMN legal_entity_name TEXT;
ALTER TABLE departments ADD COLUMN local_holiday_calendar TEXT;
ALTER TABLE employee_details ADD COLUMN slack_username TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_name TEXT;
ALTER TABLE project_tasks ADD COLUMN test_case_id TEXT;
ALTER TABLE companies ADD COLUMN domain_name TEXT;
ALTER TABLE departments ADD COLUMN is_virtual_team BOOLEAN;
ALTER TABLE employee_details ADD COLUMN github_username TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_number TEXT;
ALTER TABLE companies ADD COLUMN subsidiary_count INTEGER;
ALTER TABLE departments ADD COLUMN virtual_meeting_link TEXT;
ALTER TABLE employee_details ADD COLUMN skype_id TEXT;
ALTER TABLE projects ADD COLUMN project_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE companies ADD COLUMN branding_color TEXT;
ALTER TABLE departments ADD COLUMN security_code TEXT;
ALTER TABLE employee_details ADD COLUMN parking_spot_id TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE companies ADD COLUMN is_holding_company BOOLEAN;
ALTER TABLE departments ADD COLUMN network_zone TEXT;
ALTER TABLE employee_details ADD COLUMN security_badge_type TEXT;
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN hourly_rate_override NUMERIC(15, 2)