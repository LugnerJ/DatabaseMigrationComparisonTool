DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS data_analyst_app;

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    resource_name VARCHAR(150),
    quantity_available INTEGER,
    maintenance_date DATE
);

CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    assignment_start_date DATE
);

INSERT INTO company_departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 2000000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (3, 'Human Resources', 'Building C', 1000000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (4, 'Finance', 'Building D', 3000000.00);
INSERT INTO company_departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (5, 'Operations', 'Building E', 4000000.00);

INSERT INTO system_users (user_id, username, email) VALUES (101, 'alice_eng', 'alice@company.com');
INSERT INTO system_users (user_id, username, email) VALUES (102, 'bob_mkt', 'bob@company.com');
INSERT INTO system_users (user_id, username, email) VALUES (103, 'charlie_hr', 'charlie@company.com');
INSERT INTO system_users (user_id, username, email) VALUES (104, 'david_fin', 'david@company.com');
INSERT INTO system_users (user_id, username, email) VALUES (105, 'eve_ops', 'eve@company.com');

INSERT INTO company_projects (project_id, project_name, dept_id, start_date, project_status, priority_level) VALUES (501, 'Cloud Migration', 1, '2023-01-01', 'In Progress', 1);
INSERT INTO company_projects (project_id, project_name, dept_id, start_date, project_status, priority_level) VALUES (502, 'Brand Campaign', 2, '2023-02-01', 'Planned', 2);
INSERT INTO company_projects (project_id, project_name, dept_id, start_date, project_status, priority_level) VALUES (503, 'Recruitment Drive', 3, '2023-03-01', 'Active', 3);
INSERT INTO company_projects (project_id, project_name, dept_id, start_date, project_status, priority_level) VALUES (504, 'Q3 Audit', 4, '2023-04-01', 'Not Started', 1);
INSERT INTO company_projects (project_id, project_name, dept_id, start_date, project_status, priority_level) VALUES (505, 'Facility Upgrade', 5, '2023-05-01', 'In Progress', 2);

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_app;
GRANT SELECT ON system_users TO project_manager_app;
GRANT SELECT ON employee_performance TO data_analyst_app;
GRANT SELECT ON project_assignments TO data_analyst_app;
GRANT SELECT ON company_projects TO data_analyst_app;
GRANT SELECT ON company_departments TO data_analyst_app;

ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE company_departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE company_departments ADD COLUMN base_tax_rate NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE company_departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE company_departments ADD COLUMN security_level INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN fleet_count INTEGER;
ALTER TABLE company_departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE company_departments ADD COLUMN is_audited BOOLEAN;
ALTER TABLE company_departments ADD COLUMN compliance_score NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN last_compliance_date DATE;
ALTER TABLE company_departments ADD COLUMN facility_sq_ft INTEGER;
ALTER TABLE company_departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE company_departments ADD COLUMN cafe_rating NUMERIC(3, 2);
ALTER TABLE company_departments ADD COLUMN is_data_sensitive BOOLEAN;
ALTER TABLE company_departments ADD COLUMN backup_server_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE company_departments ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE company_departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN incident_count INTEGER;
ALTER TABLE company_departments ADD COLUMN uptime_percentage NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN vpn_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN access_key_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN data_retention_years INTEGER;
ALTER TABLE company_departments ADD COLUMN classification_tier INTEGER;
ALTER TABLE company_departments ADD COLUMN export_control_flag BOOLEAN;
ALTER TABLE company_departments ADD COLUMN disaster_recovery_ready BOOLEAN;
ALTER TABLE company_departments ADD COLUMN failover_site_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN patch_schedule VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN encryption_standard VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_vpn_mandatory BOOLEAN;
ALTER TABLE company_departments ADD COLUMN monitoring_enabled BOOLEAN;
ALTER TABLE company_departments ADD COLUMN alerting_webhook_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN daily_backup_time TIME;
ALTER TABLE company_departments ADD COLUMN admin_contact_id INTEGER;
ALTER TABLE company_departments ADD COLUMN team_capacity_percent INTEGER;
ALTER TABLE company_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN has_oncall_rotation BOOLEAN;
ALTER TABLE company_departments ADD COLUMN rotation_frequency_days INTEGER;
ALTER TABLE company_departments ADD COLUMN overtime_policy_enabled BOOLEAN;
ALTER TABLE company_departments ADD COLUMN bonus_tier_id INTEGER;
ALTER TABLE company_departments ADD COLUMN training_budget_annual NUMERIC(12, 2);
ALTER TABLE company_departments ADD COLUMN mentorship_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN internship_program_active BOOLEAN;
ALTER TABLE company_departments ADD COLUMN internship_quota INTEGER;
ALTER TABLE company_departments ADD COLUMN recruitment_agency_code VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN remote_work_policy_id INTEGER;
ALTER TABLE company_departments ADD COLUMN office_dress_code VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN has_onsite_gym BOOLEAN;
ALTER TABLE company_departments ADD COLUMN daycare_subsidized BOOLEAN;
ALTER TABLE company_departments ADD COLUMN health_insurance_plan_id INTEGER;
ALTER TABLE company_departments ADD COLUMN vacation_accrual_rate NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN retirement_match_percent NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN stock_option_eligible BOOLEAN;
ALTER TABLE company_departments ADD COLUMN has_tuition_reimbursement BOOLEAN;
ALTER TABLE company_departments ADD COLUMN relocation_package_limit NUMERIC(12, 2);
ALTER TABLE company_departments ADD COLUMN employee_referral_bonus_amount NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN safety_training_completed_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN hazardous_materials_handled BOOLEAN;
ALTER TABLE company_departments ADD COLUMN safety_officer_id INTEGER;
ALTER TABLE company_departments ADD COLUMN emergency_assembly_point VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN fire_drill_last_date DATE;
ALTER TABLE company_departments ADD COLUMN seismic_zone_rating INTEGER;
ALTER TABLE company_departments ADD COLUMN backup_generator_capacity_kw INTEGER;
ALTER TABLE company_departments ADD COLUMN has_solar_panels BOOLEAN;
ALTER TABLE company_departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE company_departments ADD COLUMN water_usage_reduction_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN waste_management_vendor VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN carbon_offset_purchased BOOLEAN;
ALTER TABLE company_departments ADD COLUMN sustainability_goals_year INTEGER;
ALTER TABLE company_departments ADD COLUMN community_outreach_active BOOLEAN;
ALTER TABLE company_departments ADD COLUMN local_charity_partner VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN corporate_social_responsibility_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN diversity_index_score NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN gender_pay_gap_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN employee_retention_rate_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN turnover_rate_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN hiring_cost_per_head NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN time_to_fill_days INTEGER;
ALTER TABLE company_departments ADD COLUMN applicant_pool_size INTEGER;
ALTER TABLE company_departments ADD COLUMN interview_success_rate_pct NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN background_check_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN drug_testing_policy_id INTEGER;
ALTER TABLE company_departments ADD COLUMN physical_exam_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE company_departments ADD COLUMN access_badge_type VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN biometric_entry_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN video_surveillance_enabled BOOLEAN;
ALTER TABLE company_departments ADD COLUMN visitor_log_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN external_audit_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN regulatory_body_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN license_number VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN license_expiry_date DATE;
ALTER TABLE company_departments ADD COLUMN annual_regulatory_fee NUMERIC(12, 2);