DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS hr_admin;
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    priority_level INTEGER,
    manager_name TEXT
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_role TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name TEXT
);
CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    asset_name VARCHAR(255),
    purchase_value INTEGER,
    acquisition_date DATE
);
CREATE TABLE company_meta (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value TEXT,
    updated_at TIMESTAMP
);
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG01'), ('Human Resources', 'HR01'), ('Finance', 'FIN01');
INSERT INTO projects (project_title, priority_level) VALUES ('Alpha Core', 1), ('Beta Optimization', 2), ('Gamma Infrastructure', 3);
INSERT INTO employee_records (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'j.doe@company.com', 1), ('Jane', 'Smith', 'j.smith@company.com', 2);
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (1, 1, 'Lead Developer'), (2, 2, 'Project Manager');
INSERT INTO employee_performance (emp_id, rating, comments) VALUES (1, 5, 'Exceptional'), (2, 4, 'Solid Performance');
INSERT INTO department_assets (dept_id, asset_name, purchase_value) VALUES (1, 'Server Rack', 5000), (1, 'Development Workstation', 2500);
INSERT INTO company_meta (meta_key, meta_value) VALUES ('version', '1.0.0'), ('maintenance_mode', 'false');
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT ON departments TO audit_user;
GRANT SELECT ON employee_records TO audit_user;
GRANT SELECT ON project_assignments TO audit_user;
GRANT SELECT ON employee_performance TO audit_user;
GRANT SELECT ON department_assets TO audit_user;
GRANT SELECT ON projects TO audit_user;
ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employee_records ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE department_assets ADD COLUMN maintenance_status TEXT;
ALTER TABLE company_meta ADD COLUMN created_by TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE department_assets ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE company_meta ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_records ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN completion_deadline DATE;
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE department_assets ADD COLUMN disposal_date DATE;
ALTER TABLE company_meta ADD COLUMN organization_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE employee_records ADD COLUMN previous_experience_years INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_needs TEXT;
ALTER TABLE department_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE company_meta ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility_status BOOLEAN;
ALTER TABLE department_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN project_phase TEXT;
ALTER TABLE employee_performance ADD COLUMN review_status VARCHAR(50);
ALTER TABLE department_assets ADD COLUMN assigned_to_emp_id INTEGER;
ALTER TABLE company_meta ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN development_plan_created BOOLEAN;
ALTER TABLE department_assets ADD COLUMN physical_location TEXT;
ALTER TABLE company_meta ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE department_assets ADD COLUMN purchase_order_number VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_records ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE employee_performance ADD COLUMN mid_year_review_completed BOOLEAN;
ALTER TABLE department_assets ADD COLUMN lease_agreement_id VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN parent_company_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN;
ALTER TABLE employee_records ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN manager_approval_date DATE;
ALTER TABLE department_assets ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE company_meta ADD COLUMN business_registration_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE department_assets ADD COLUMN depreciation_method VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN web_portal_url TEXT;
ALTER TABLE departments ADD COLUMN manager_contact_id INTEGER;
ALTER TABLE employee_records ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE department_assets ADD COLUMN current_value NUMERIC(15, 2);
ALTER TABLE company_meta ADD COLUMN duns_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employee_records ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN meeting_room_id VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN previous_rating INTEGER;
ALTER TABLE department_assets ADD COLUMN replacement_value NUMERIC(15, 2);
ALTER TABLE company_meta ADD COLUMN logo_url TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employee_records ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN feedback_summary TEXT;
ALTER TABLE department_assets ADD COLUMN maintenance_schedule_interval_months INTEGER;
ALTER TABLE company_meta ADD COLUMN primary_currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN department_website_url TEXT;
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN competency_score NUMERIC(5, 2);
ALTER TABLE department_assets ADD COLUMN asset_category VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN default_locale VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employee_performance ADD COLUMN strength_areas TEXT;
ALTER TABLE department_assets ADD COLUMN is_decommissioned BOOLEAN;
ALTER TABLE company_meta ADD COLUMN headquarters_address TEXT;
ALTER TABLE departments ADD COLUMN cluster_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN home_phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INTEGER;
ALTER TABLE department_assets ADD COLUMN current_user_id INTEGER;
ALTER TABLE company_meta ADD COLUMN time_zone_default VARCHAR(50);
ALTER TABLE departments ADD COLUMN alias_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN start_time_preference TIME;
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN notes_visibility_flag BOOLEAN;
ALTER TABLE department_assets ADD COLUMN last_serviced_date DATE;
ALTER TABLE company_meta ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN vpn_group_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN end_time_preference TIME;
ALTER TABLE projects ADD COLUMN prototype_link TEXT;
ALTER TABLE employee_performance ADD COLUMN final_approval_by VARCHAR(100);
ALTER TABLE department_assets ADD COLUMN assigned_date DATE;
ALTER TABLE company_meta ADD COLUMN registry_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN routing_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN annual_goals_list TEXT;
ALTER TABLE department_assets ADD COLUMN last_audit_status VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN fallback_dept_id INTEGER;
ALTER TABLE employee_records ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN hr_note TEXT;
ALTER TABLE department_assets ADD COLUMN is_lease_to_own BOOLEAN;
ALTER TABLE company_meta ADD COLUMN founding_year INTEGER;