DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS employee_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    capacity INTEGER DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    location_id INTEGER REFERENCES office_locations(location_id),
    resource_name TEXT NOT NULL,
    quantity INTEGER DEFAULT 0,
    maintenance_interval_days INTEGER DEFAULT 30,
    last_service_date DATE
);
CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    role_name TEXT NOT NULL,
    clearance_level INTEGER DEFAULT 1,
    can_approve_requests BOOLEAN DEFAULT FALSE,
    system_access_code TEXT
);
CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    role_id INTEGER REFERENCES employee_roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    bonus_percentage NUMERIC(5, 2) DEFAULT 0.00
);
CREATE TABLE project_meta (
    project_id SERIAL PRIMARY KEY,
    project_title TEXT NOT NULL,
    project_code TEXT UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'PLANNED'
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    project_id INTEGER REFERENCES project_meta(project_id),
    hours_allocated INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO office_locations (name, capacity) VALUES ('Headquarters', 500);
INSERT INTO office_locations (name, capacity) VALUES ('Satellite Office A', 50);
INSERT INTO office_locations (name, capacity) VALUES ('Satellite Office B', 75);
INSERT INTO office_locations (name, capacity) VALUES ('Research Lab', 25);
INSERT INTO office_locations (name, capacity) VALUES ('Storage Hub', 200);
INSERT INTO employee_roles (role_name, clearance_level, can_approve_requests) VALUES ('Admin', 5, TRUE);
INSERT INTO employee_roles (role_name, clearance_level, can_approve_requests) VALUES ('Manager', 4, TRUE);
INSERT INTO employee_roles (role_name, clearance_level, can_approve_requests) VALUES ('Analyst', 2, FALSE);
INSERT INTO employee_roles (role_name, clearance_level, can_approve_requests) VALUES ('Staff', 1, FALSE);
INSERT INTO employee_details (first_name, last_name, email, role_id, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 2, 85000);
INSERT INTO employee_details (first_name, last_name, email, role_id, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 3, 65000);
INSERT INTO project_meta (project_title, project_code, budget, start_date, end_date) VALUES ('Alpha Strategy', 'A-001', 1000000, '2024-01-01', '2024-12-31');
INSERT INTO project_meta (project_title, project_code, budget, start_date, end_date) VALUES ('Beta Migration', 'B-002', 500000, '2024-06-01', '2025-06-01');
INSERT INTO department_resources (location_id, resource_name, quantity) VALUES (1, 'Server Rack', 10);
INSERT INTO department_resources (location_id, resource_name, quantity) VALUES (1, 'Office Chair', 500);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, is_lead) VALUES (1, 1, 120, TRUE);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, is_lead) VALUES (2, 1, 80, FALSE);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, is_lead) VALUES (2, 2, 40, FALSE);
ALTER TABLE employee_details ADD COLUMN middle_name TEXT;
ALTER TABLE employee_details ADD COLUMN phone_number TEXT;
ALTER TABLE project_meta ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE office_locations ADD COLUMN floor_count INTEGER DEFAULT 1;
ALTER TABLE department_resources ADD COLUMN supplier_name TEXT;
ALTER TABLE project_assignments ADD COLUMN phase TEXT;
ALTER TABLE project_meta ADD COLUMN risk_level INTEGER DEFAULT 1;
ALTER TABLE office_locations ADD COLUMN zone_code TEXT;
ALTER TABLE employee_roles ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE employee_details ADD COLUMN current_status TEXT DEFAULT 'ACTIVE';
ALTER TABLE project_assignments ADD COLUMN completion_status INTEGER DEFAULT 0;
ALTER TABLE project_meta ADD COLUMN documentation_url TEXT;
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(4, 2) DEFAULT 0.05;
ALTER TABLE office_locations ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_summary TEXT;
ALTER TABLE employee_roles ADD COLUMN description TEXT;
ALTER TABLE project_meta ADD COLUMN client_reference TEXT;
ALTER TABLE office_locations ADD COLUMN building_code TEXT;
ALTER TABLE employee_details ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_meta ADD COLUMN internal_approval_date DATE;
ALTER TABLE department_resources ADD COLUMN model_number TEXT;
ALTER TABLE office_locations ADD COLUMN internet_provider TEXT;
ALTER TABLE employee_roles ADD COLUMN max_salary_limit INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_meta ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE office_locations ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employee_roles ADD COLUMN created_by_id INTEGER;
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_meta ADD COLUMN audit_trail TEXT;
ALTER TABLE department_resources ADD COLUMN unit_cost NUMERIC(10, 2);
ALTER TABLE office_locations ADD COLUMN power_consumption_kw NUMERIC(6, 2);
ALTER TABLE employee_roles ADD COLUMN is_system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN blood_type TEXT;
ALTER TABLE project_assignments ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_meta ADD COLUMN stakeholder_list TEXT;
ALTER TABLE department_resources ADD COLUMN last_audit_date DATE;
ALTER TABLE office_locations ADD COLUMN ventilation_type TEXT;
ALTER TABLE employee_roles ADD COLUMN group_id INTEGER;
ALTER TABLE employee_details ADD COLUMN years_of_service INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_meta ADD COLUMN kpi_threshold NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN tag_id TEXT;
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_roles ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN preferred_language TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_request_id INTEGER;
ALTER TABLE project_meta ADD COLUMN secondary_code TEXT;
ALTER TABLE department_resources ADD COLUMN is_portable BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE employee_roles ADD COLUMN rank_value INTEGER;
ALTER TABLE employee_details ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_meta ADD COLUMN regulatory_compliance_code TEXT;
ALTER TABLE department_resources ADD COLUMN serial_number TEXT;
ALTER TABLE office_locations ADD COLUMN air_quality_index INTEGER;
ALTER TABLE employee_roles ADD COLUMN base_clearance INTEGER;
ALTER TABLE employee_details ADD COLUMN passport_id TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_meta ADD COLUMN quarterly_budget_review BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN asset_type TEXT;
ALTER TABLE office_locations ADD COLUMN primary_contact_email TEXT;
ALTER TABLE employee_roles ADD COLUMN security_category TEXT;
ALTER TABLE employee_details ADD COLUMN social_security_number TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_meta ADD COLUMN market_segment TEXT;
ALTER TABLE department_resources ADD COLUMN location_description TEXT;
ALTER TABLE office_locations ADD COLUMN emergency_exits INTEGER;
ALTER TABLE employee_roles ADD COLUMN default_timeout_minutes INTEGER;
ALTER TABLE employee_details ADD COLUMN gender_identity TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern TEXT;
ALTER TABLE project_meta ADD COLUMN growth_index NUMERIC(4, 2);
ALTER TABLE department_resources ADD COLUMN power_rating TEXT;
ALTER TABLE office_locations ADD COLUMN sprinkler_system_check_date DATE;
ALTER TABLE employee_roles ADD COLUMN restriction_level INTEGER;
ALTER TABLE employee_details ADD COLUMN health_insurance_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_meta ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE department_resources ADD COLUMN repair_history TEXT;
ALTER TABLE office_locations ADD COLUMN main_gate_code TEXT;
ALTER TABLE employee_roles ADD COLUMN visibility_setting TEXT;
ALTER TABLE employee_details ADD COLUMN retirement_date DATE;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_meta ADD COLUMN forecast_accuracy NUMERIC(4, 2);
ALTER TABLE department_resources ADD COLUMN procurement_order_id TEXT;
ALTER TABLE office_locations ADD COLUMN building_age_years INTEGER;
ALTER TABLE employee_roles ADD COLUMN portal_theme TEXT;
ALTER TABLE employee_details ADD COLUMN license_plate_number TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE project_meta ADD COLUMN operational_cost_baseline NUMERIC(12, 2);
ALTER TABLE department_resources ADD COLUMN condition_rating INTEGER;
ALTER TABLE office_locations ADD COLUMN wifi_ssid TEXT;
ALTER TABLE employee_roles ADD COLUMN access_time_start TIME;
ALTER TABLE employee_details ADD COLUMN tax_status TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_meta ADD COLUMN project_manager_id INTEGER;
ALTER TABLE department_resources ADD COLUMN color_code TEXT;
ALTER TABLE office_locations ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employee_roles ADD COLUMN access_time_end TIME;
ALTER TABLE employee_details ADD COLUMN bank_account_iban TEXT;
ALTER TABLE project_assignments ADD COLUMN total_cost_to_date NUMERIC(12, 2);
ALTER TABLE project_meta ADD COLUMN environment_setup_date DATE;
ALTER TABLE department_resources ADD COLUMN software_version TEXT;
ALTER TABLE office_locations ADD COLUMN last_inspected_by TEXT;
ALTER TABLE employee_roles ADD COLUMN login_attempts_allowed INTEGER;
ALTER TABLE employee_details ADD COLUMN union_member_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE project_meta ADD COLUMN objective_statement TEXT;
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE office_locations ADD COLUMN occupancy_sensor_id TEXT;
ALTER TABLE employee_roles ADD COLUMN authentication_type TEXT;
ALTER TABLE employee_details ADD COLUMN job_title_display TEXT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2)