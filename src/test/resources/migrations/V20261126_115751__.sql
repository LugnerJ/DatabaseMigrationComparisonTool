DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    operating_region VARCHAR(50),
    headcount_limit INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    position_title VARCHAR(50),
    remote_eligible BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    emergency_contact VARCHAR(100),
    social_security_hash VARCHAR(256),
    is_contractor BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(100),
    acquisition_date DATE,
    estimated_value NUMERIC(12, 2),
    maintenance_interval_days INTEGER,
    serial_number VARCHAR(50),
    status_code VARCHAR(20)
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100),
    bonus_amount NUMERIC(12, 2),
    goal_achievement_percent NUMERIC(5, 2),
    improvement_plan_needed BOOLEAN,
    peer_review_summary TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(100),
    role_in_project VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN,
    priority_level VARCHAR(10),
    manager_approval_signed BOOLEAN
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
GRANT SELECT ON departments TO manager_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation, is_active, manager_name, operating_region, headcount_limit) 
VALUES (1, 'Engineering', 'New York', 500000.00, TRUE, 'Alice Smith', 'North America', 50);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, is_active, manager_name, operating_region, headcount_limit) 
VALUES (2, 'Marketing', 'London', 250000.00, TRUE, 'Bob Jones', 'Europe', 30);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation, is_active, manager_name, operating_region, headcount_limit) 
VALUES (3, 'Sales', 'Tokyo', 300000.00, TRUE, 'Charlie Brown', 'Asia', 40);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, position_title, remote_eligible, years_of_experience, access_level)
VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, 'Senior Dev', TRUE, 5, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, position_title, remote_eligible, years_of_experience, access_level)
VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2021-03-22', 72000.00, 'Coordinator', FALSE, 3, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, position_title, remote_eligible, years_of_experience, access_level)
VALUES (103, 'Mike', 'Ross', 'mross@corp.com', 3, '2019-11-05', 95000.00, 'Manager', TRUE, 7, 4);

INSERT INTO department_resources (resource_id, department_id, resource_name, acquisition_date, estimated_value, maintenance_interval_days, serial_number, status_code)
VALUES (1, 1, 'Server Rack A', '2022-06-01', 15000.00, 90, 'SN-10001', 'ACTIVE');
INSERT INTO department_resources (resource_id, department_id, resource_name, acquisition_date, estimated_value, maintenance_interval_days, serial_number, status_code)
VALUES (2, 2, 'Printer Fleet', '2023-01-10', 5000.00, 30, 'SN-20002', 'MAINTENANCE');
INSERT INTO department_resources (resource_id, department_id, resource_name, acquisition_date, estimated_value, maintenance_interval_days, serial_number, status_code)
VALUES (3, 3, 'Laptops Batch', '2022-12-15', 20000.00, 365, 'SN-30003', 'ACTIVE');

INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_name, bonus_amount, goal_achievement_percent, improvement_plan_needed)
VALUES (1, 101, '2023-12-01', 5, 'Excellent contributions to the API core.', 'Alice Smith', 5000.00, 98.50, FALSE);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_name, bonus_amount, goal_achievement_percent, improvement_plan_needed)
VALUES (2, 102, '2023-12-05', 4, 'Steady progress on campaign management.', 'Bob Jones', 2000.00, 85.00, FALSE);
INSERT INTO employee_performance (performance_id, employee_id, review_date, rating, comments, reviewer_name, bonus_amount, goal_achievement_percent, improvement_plan_needed)
VALUES (3, 103, '2023-12-10', 3, 'Needs to focus on lead conversion rates.', 'Charlie Brown', 1000.00, 70.00, TRUE);

INSERT INTO project_assignments (assignment_id, employee_id, project_name, role_in_project, hours_allocated, start_date, end_date, is_billable, priority_level, manager_approval_signed)
VALUES (1, 101, 'Cloud Migration', 'Lead Architect', 400, '2024-01-01', '2024-06-30', TRUE, 'HIGH', TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, role_in_project, hours_allocated, start_date, end_date, is_billable, priority_level, manager_approval_signed)
VALUES (2, 102, 'Brand Redesign', 'Coordinator', 200, '2024-02-01', '2024-04-01', TRUE, 'MEDIUM', TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, role_in_project, hours_allocated, start_date, end_date, is_billable, priority_level, manager_approval_signed)
VALUES (3, 103, 'Q1 Sales Drive', 'Lead', 500, '2024-01-01', '2024-03-31', FALSE, 'URGENT', TRUE);

ALTER TABLE departments ADD COLUMN internal_audit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(256);
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN depreciation_rate_percent NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill_set VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE project_assignments ADD COLUMN client_id_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN tertiary_emergency_contact VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN lease_expiration_date DATE;
ALTER TABLE employee_performance ADD COLUMN career_path_interest VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_identifier VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN promotion_readiness_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN network_subnet_range VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE department_resources ADD COLUMN warehouse_id VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN manager_signature_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN architectural_design_doc_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_address VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN technician_name VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score NUMERIC(3, 1);
ALTER TABLE departments ADD COLUMN emergency_evacuation_point VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN last_serviced_date DATE;
ALTER TABLE employee_performance ADD COLUMN disciplinary_record_bool BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN dependency_graph_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN parking_spot_allocation INTEGER;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN warranty_details VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN soft_skills_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_system_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN asset_tag_qr_code_url VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN project_completion_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN sprint_velocity_score NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN primary_utility_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_medical_info TEXT;
ALTER TABLE department_resources ADD COLUMN salvage_value NUMERIC(12, 2);
ALTER TABLE employee_performance ADD COLUMN next_review_suggested_date DATE;
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_service_schedule VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN location_latitude NUMERIC(10, 8);
ALTER TABLE employee_performance ADD COLUMN leadership_potential_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN continuous_integration_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN air_quality_sensor_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE department_resources ADD COLUMN location_longitude NUMERIC(11, 8);
ALTER TABLE employee_performance ADD COLUMN core_values_alignment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN documentation_completeness_percent NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN power_consumption_peak_kw NUMERIC(8, 2);
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN calibration_standard_used VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN work_life_balance_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN security_audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN water_usage_monthly_gallons NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN purchase_order_number VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN cross_departmental_contribution_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN customer_satisfaction_target_score NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN waste_management_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN manufacturer_contact_email VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN conflict_resolution_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN stakeholder_feedback_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN recycling_bin_count INTEGER;
ALTER TABLE employees ADD COLUMN retirement_fund_account_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN average_usage_hours_per_day NUMERIC(4, 2);
ALTER TABLE employee_performance ADD COLUMN adaptability_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hardware_requirements_list TEXT;
ALTER TABLE departments ADD COLUMN elevator_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN power_socket_type VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN communication_clarity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN software_stack_version_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN keycard_system_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE department_resources ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE employee_performance ADD COLUMN punctuality_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN latency_tolerance_ms INTEGER;
ALTER TABLE departments ADD COLUMN lobby_security_guard_count INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email_address VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN height_cm NUMERIC(8, 2);
ALTER TABLE employee_performance ADD COLUMN initiative_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN scalability_target_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_temp_threshold_celsius NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE department_resources ADD COLUMN width_cm NUMERIC(8, 2);
ALTER TABLE employee_performance ADD COLUMN learning_agility_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN legacy_system_dependency_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN smart_lighting_control_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN depth_cm NUMERIC(8, 2);
ALTER TABLE employee_performance ADD COLUMN public_speaking_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN user_testing_required BOOLEAN;
ALTER TABLE departments ADD COLUMN public_address_system_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN operating_temperature_range_celsius VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN technical_debt_awareness_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN data_privacy_compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN guest_wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN height_cm_int INTEGER;
ALTER TABLE department_resources ADD COLUMN power_consumption_watts NUMERIC(8, 2);
ALTER TABLE employee_performance ADD COLUMN creativity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN storage_capacity_requirement_gb NUMERIC(10, 2)