DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS clients;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    annual_revenue DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    status VARCHAR(50)
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    head_of_department VARCHAR(255),
    office_location VARCHAR(255)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(12, 2),
    role VARCHAR(100)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked DECIMAL(5, 2),
    log_date DATE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE,
    role_in_project VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON clients, projects, client_contacts TO project_manager;
GRANT SELECT ON employees, work_logs, project_assignments TO data_analyst;

INSERT INTO clients (name, industry, annual_revenue, is_active) VALUES ('Acme Corp', 'Manufacturing', 5000000.00, TRUE);
INSERT INTO clients (name, industry, annual_revenue, is_active) VALUES ('Globex', 'Technology', 12000000.00, TRUE);
INSERT INTO clients (name, industry, annual_revenue, is_active) VALUES ('Soylent Corp', 'Food', 800000.00, TRUE);
INSERT INTO clients (name, industry, annual_revenue, is_active) VALUES ('Initech', 'Software', 4500000.00, FALSE);
INSERT INTO clients (name, industry, annual_revenue, is_active) VALUES ('Umbrella Corp', 'Pharma', 9999999.99, TRUE);

INSERT INTO departments (name, head_of_department, office_location) VALUES ('Engineering', 'Alice Smith', 'Building A');
INSERT INTO departments (name, head_of_department, office_location) VALUES ('Sales', 'Bob Johnson', 'Building B');
INSERT INTO departments (name, head_of_department, office_location) VALUES ('Human Resources', 'Charlie Davis', 'Building C');
INSERT INTO departments (name, head_of_department, office_location) VALUES ('Marketing', 'Diana Prince', 'Building D');
INSERT INTO departments (name, head_of_department, office_location) VALUES ('Finance', 'Edward Norton', 'Building E');

INSERT INTO employees (dept_id, first_name, last_name, hire_date, salary, role) VALUES (1, 'John', 'Doe', '2020-01-15', 75000.00, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, hire_date, salary, role) VALUES (1, 'Jane', 'Smith', '2021-03-22', 82000.00, 'Senior Developer');
INSERT INTO employees (dept_id, first_name, last_name, hire_date, salary, role) VALUES (2, 'Mike', 'Brown', '2019-07-10', 60000.00, 'Account Manager');
INSERT INTO employees (dept_id, first_name, last_name, hire_date, salary, role) VALUES (3, 'Sarah', 'Wilson', '2022-01-05', 55000.00, 'HR Assistant');
INSERT INTO employees (dept_id, first_name, last_name, hire_date, salary, role) VALUES (4, 'Kevin', 'Miller', '2018-11-30', 65000.00, 'Marketer');

INSERT INTO projects (client_id, title, start_date, end_date, budget, status) VALUES (1, 'Widget Upgrade', '2023-01-01', '2023-12-31', 100000.00, 'Active');
INSERT INTO projects (client_id, title, start_date, end_date, budget, status) VALUES (2, 'AI Migration', '2023-02-01', '2024-02-01', 250000.00, 'Active');
INSERT INTO projects (client_id, title, start_date, end_date, budget, status) VALUES (3, 'New Food Product', '2023-06-01', '2023-12-01', 75000.00, 'Planned');
INSERT INTO projects (client_id, title, start_date, end_date, budget, status) VALUES (1, 'Legacy Support', '2022-01-01', '2022-12-31', 50000.00, 'Completed');
INSERT INTO projects (client_id, title, start_date, end_date, budget, status) VALUES (5, 'Bio Research', '2023-09-01', '2025-09-01', 500000.00, 'Active');

INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (1, 1, 8.0, '2023-05-01', 'Worked on backend');
INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (2, 2, 7.5, '2023-05-01', 'Cloud infrastructure setup');
INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (1, 1, 4.0, '2023-05-02', 'API debugging');
INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (2, 2, 8.0, '2023-05-02', 'Training models');
INSERT INTO work_logs (emp_id, project_id, hours_worked, log_date, description) VALUES (1, 4, 2.0, '2023-05-03', 'Maintenance');

INSERT INTO project_assignments (project_id, emp_id, assigned_date, role_in_project) VALUES (1, 1, '2023-01-01', 'Backend Lead');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, role_in_project) VALUES (2, 2, '2023-02-01', 'Cloud Architect');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, role_in_project) VALUES (3, 1, '2023-06-01', 'Consultant');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, role_in_project) VALUES (5, 2, '2023-09-01', 'Researcher');
INSERT INTO project_assignments (project_id, emp_id, assigned_date, role_in_project) VALUES (1, 2, '2023-01-01', 'Tester');

ALTER TABLE clients ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE work_logs ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN budget_annual DECIMAL(15,2);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE clients ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE work_logs ADD COLUMN location_code VARCHAR(10);
ALTER TABLE client_contacts ADD COLUMN position_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override DECIMAL(10,2);
ALTER TABLE clients ADD COLUMN contact_person_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE work_logs ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE client_contacts ADD COLUMN department_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN employee_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE clients ADD COLUMN founding_year INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN task_id INTEGER;
ALTER TABLE client_contacts ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE clients ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score DECIMAL(4,2);
ALTER TABLE work_logs ADD COLUMN equipment_id INTEGER;
ALTER TABLE client_contacts ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_code VARCHAR(20);
ALTER TABLE clients ADD COLUMN social_media_handle VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN;
ALTER TABLE work_logs ADD COLUMN overtime_hours DECIMAL(5,2);
ALTER TABLE client_contacts ADD COLUMN linked_in_profile VARCHAR(500);
ALTER TABLE departments ADD COLUMN equipment_budget DECIMAL(15,2);
ALTER TABLE project_assignments ADD COLUMN end_date_actual DATE;
ALTER TABLE clients ADD COLUMN business_license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE work_logs ADD COLUMN weather_impact_notes VARCHAR(255);
ALTER TABLE client_contacts ADD COLUMN secretary_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN target_utilization_pct INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_review_status VARCHAR(50);
ALTER TABLE clients ADD COLUMN tax_status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE projects ADD COLUMN sub_contractor_needed BOOLEAN;
ALTER TABLE work_logs ADD COLUMN project_phase_id INTEGER;
ALTER TABLE client_contacts ADD COLUMN mobile_app_access BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_allocated DECIMAL(5,2);
ALTER TABLE clients ADD COLUMN credit_limit_amount DECIMAL(15,2);
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_audience_segment VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN quality_control_check_by VARCHAR(100);
ALTER TABLE client_contacts ADD COLUMN vacation_notice_period_days INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN milestone_delivery_date DATE;
ALTER TABLE clients ADD COLUMN website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE work_logs ADD COLUMN client_signature_required BOOLEAN;
ALTER TABLE client_contacts ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE departments ADD COLUMN printer_access_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_facing_role BOOLEAN;
ALTER TABLE clients ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN feedback_score_avg DECIMAL(3,2);
ALTER TABLE work_logs ADD COLUMN cost_code_id VARCHAR(20);
ALTER TABLE client_contacts ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shadow_mentor_id INTEGER;
ALTER TABLE clients ADD COLUMN key_account_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN prototype_version_id VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE client_contacts ADD COLUMN newsletter_subscriber_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_wiki_page_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE clients ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_trend_id INTEGER;
ALTER TABLE work_logs ADD COLUMN remote_connection_ip VARCHAR(45);
ALTER TABLE client_contacts ADD COLUMN event_invite_list_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_limit INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_tag_id INTEGER;
ALTER TABLE clients ADD COLUMN secondary_industry_segment VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date_estimate DATE;
ALTER TABLE work_logs ADD COLUMN project_manager_approval_flag BOOLEAN;
ALTER TABLE client_contacts ADD COLUMN birthday_date DATE;
ALTER TABLE departments ADD COLUMN desk_cleanliness_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_bonus_pct INTEGER;
ALTER TABLE clients ADD COLUMN risk_rating_level INTEGER;
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE work_logs ADD COLUMN work_from_home_flag BOOLEAN;
ALTER TABLE client_contacts ADD COLUMN preferred_meeting_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN quiet_zone_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN cross_functional_tag_id INTEGER;
ALTER TABLE clients ADD COLUMN referral_source_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN data_security_tier_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN user_device_id VARCHAR(100)