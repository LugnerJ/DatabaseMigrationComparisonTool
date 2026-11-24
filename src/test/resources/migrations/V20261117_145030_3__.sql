DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    employment_status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_id INTEGER REFERENCES employee_profiles(emp_id),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    completion_percentage INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(255),
    allocated_hours_per_week INTEGER
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employee_profiles TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_tasks TO app_readonly;
GRANT SELECT ON TABLE task_comments TO app_readonly;
GRANT SELECT ON TABLE project_assignments TO app_readonly;
INSERT INTO departments (dept_name, dept_code, office_location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_name, dept_code, office_location, budget_limit) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_name, dept_code, office_location, budget_limit) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);
INSERT INTO departments (dept_name, dept_code, office_location, budget_limit) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO departments (dept_name, dept_code, office_location, budget_limit) VALUES ('Finance', 'FIN', 'Building E', 150000.00);
INSERT INTO employee_profiles (full_name, email, dept_id, salary, job_title) VALUES ('Alice Smith', 'alice@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employee_profiles (full_name, email, dept_id, salary, job_title) VALUES ('Bob Jones', 'bob@company.com', 1, 85000, 'Software Developer');
INSERT INTO employee_profiles (full_name, email, dept_id, salary, job_title) VALUES ('Charlie Brown', 'charlie@company.com', 2, 70000, 'HR Specialist');
INSERT INTO employee_profiles (full_name, email, dept_id, salary, job_title) VALUES ('Diana Prince', 'diana@company.com', 3, 75000, 'Marketing Lead');
INSERT INTO employee_profiles (full_name, email, dept_id, salary, job_title) VALUES ('Evan Wright', 'evan@company.com', 4, 65000, 'Sales Associate');
INSERT INTO projects (project_name, start_date, lead_id, status, priority_level) VALUES ('Database Migration', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, lead_id, status, priority_level) VALUES ('New Branding', '2023-02-15', 4, 'Planned', 2);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Schema Design', 'Define table structures', 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (1, 'Data Import', 'Load historical data', 2);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to) VALUES (2, 'Logo Design', 'Design new company logo', 4);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema design complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still working on data mapping');
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours_per_week) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours_per_week) VALUES (1, 2, 'Backend Developer', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocated_hours_per_week) VALUES (2, 4, 'Project Lead', 20);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN work_from_home BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN is_internal_billing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours_to_complete INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN approved_by INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_internal NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE departments ADD COLUMN accessibility_compliant BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN professional_certifications TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN override_budget_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN required_security_clearance_level INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN secondary_emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE departments ADD COLUMN service_catalog_link VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN last_updated_by INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE departments ADD COLUMN iso_standard_certification_date DATE;
ALTER TABLE employee_profiles ADD COLUMN anniversary_reminder_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN pinned_by INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE project_assignments ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN local_currency_code VARCHAR(3);
ALTER TABLE employee_profiles ADD COLUMN preferred_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN vendor_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_director_id INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE employee_profiles ADD COLUMN disability_disclosure_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_weight INTEGER;
ALTER TABLE task_comments ADD COLUMN original_content_snapshot TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN organizational_unit_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_pass_count INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN remote_work_agreement_date DATE;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE task_comments ADD COLUMN spam_score NUMERIC(5, 4);
ALTER TABLE project_assignments ADD COLUMN project_billing_rate_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN passport_number_hashed VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_zone_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN work_item_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN extension_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit_manager_id INTEGER REFERENCES employee_profiles(emp_id);
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_frequency_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN metadata_blob_info VARCHAR(1000)