DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS service_account_app;
CREATE ROLE service_account_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT,
    phone_number TEXT,
    address_line_1 TEXT,
    address_line_2 TEXT,
    city TEXT,
    postal_code TEXT
);
CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER,
    description TEXT,
    manager_id INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    client_name TEXT,
    contract_value NUMERIC(15, 2),
    is_internal BOOLEAN,
    region TEXT,
    tags TEXT[]
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    assigned_by_id INTEGER REFERENCES employees(employee_id),
    category TEXT,
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    approved_by TEXT,
    security_clearance_level INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account_app;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 95000.00);
INSERT INTO project_metadata (project_name, status, priority, estimated_hours) VALUES ('Alpha', 'In Progress', 1, 1200);
INSERT INTO project_metadata (project_name, status, priority, estimated_hours) VALUES ('Beta', 'Planned', 2, 800);
INSERT INTO employee_tasks (employee_id, title, complexity_level) VALUES (1, 'Setup DB Schema', 5);
INSERT INTO employee_tasks (employee_id, title, complexity_level) VALUES (2, 'Design API', 8);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Systems Architect', 50);
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(20);
ALTER TABLE project_metadata ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employee_tasks ADD COLUMN last_updated_by TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN identification_number TEXT;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE employees ADD COLUMN secondary_language TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN uniform_size TEXT;
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN eye_color TEXT;
ALTER TABLE employees ADD COLUMN hair_color TEXT;
ALTER TABLE employees ADD COLUMN commute_method TEXT;
ALTER TABLE employees ADD COLUMN license_plate TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN office_building_code TEXT;
ALTER TABLE employees ADD COLUMN computer_asset_tag TEXT;
ALTER TABLE employees ADD COLUMN laptop_serial_number TEXT;
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN keycard_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN security_question_1 TEXT;
ALTER TABLE employees ADD COLUMN security_answer_1 TEXT;
ALTER TABLE employees ADD COLUMN security_question_2 TEXT;
ALTER TABLE employees ADD COLUMN security_answer_2 TEXT;
ALTER TABLE employees ADD COLUMN emergency_access_code TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN personal_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN retirement_contribution_pct NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN dental_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN vision_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN life_insurance_coverage NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN spouse_name TEXT;
ALTER TABLE employees ADD COLUMN child_count INTEGER;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN gender TEXT;
ALTER TABLE employees ADD COLUMN ethnic_group TEXT;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN citizenship_country TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN visa_type TEXT;
ALTER TABLE employees ADD COLUMN work_authorization_expiry DATE;
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN next_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN reports_to_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE employees ADD COLUMN preferred_meeting_time_start TIME;
ALTER TABLE employees ADD COLUMN preferred_meeting_time_end TIME;
ALTER TABLE employees ADD COLUMN skype_handle TEXT;
ALTER TABLE employees ADD COLUMN slack_handle TEXT;
ALTER TABLE employees ADD COLUMN github_handle TEXT;
ALTER TABLE employees ADD COLUMN stackoverflow_handle TEXT;
ALTER TABLE employees ADD COLUMN personal_website_url TEXT;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE employees ADD COLUMN publications_list TEXT;
ALTER TABLE employees ADD COLUMN awards_list TEXT;
ALTER TABLE employees ADD COLUMN military_service_details TEXT;
ALTER TABLE employees ADD COLUMN volunteer_history TEXT;
ALTER TABLE employees ADD COLUMN special_skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE employees ADD COLUMN banner_picture_path TEXT;
ALTER TABLE employees ADD COLUMN privacy_settings_json TEXT;
ALTER TABLE employees ADD COLUMN notification_preferences_json TEXT;
ALTER TABLE employees ADD COLUMN theme_preference TEXT;
ALTER TABLE employees ADD COLUMN font_size_preference INTEGER;
ALTER TABLE employees ADD COLUMN accessibility_settings_json TEXT;
ALTER TABLE employees ADD COLUMN last_login_ip TEXT;
ALTER TABLE employees ADD COLUMN last_login_agent TEXT;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_secret_key TEXT;
ALTER TABLE employees ADD COLUMN password_reset_token TEXT;
ALTER TABLE employees ADD COLUMN password_reset_expiry TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_creation_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_last_modified_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN user_role_scope TEXT;
ALTER TABLE employees ADD COLUMN tenant_id INTEGER;
ALTER TABLE employees ADD COLUMN organization_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN region_code TEXT;
ALTER TABLE employees ADD COLUMN country_code TEXT;
ALTER TABLE employees ADD COLUMN province_state TEXT;
ALTER TABLE employees ADD COLUMN street_number TEXT;
ALTER TABLE employees ADD COLUMN building_name TEXT;
ALTER TABLE employees ADD COLUMN suite_number TEXT;
ALTER TABLE employees ADD COLUMN neighborhood TEXT;
ALTER TABLE employees ADD COLUMN district TEXT;
ALTER TABLE employees ADD COLUMN county TEXT;
ALTER TABLE employees ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE employees ADD COLUMN longitude NUMERIC(11, 8)