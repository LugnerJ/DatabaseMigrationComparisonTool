DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP ROLE IF EXISTS manager_role;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN office_wifi_password_strength_code VARCHAR(10) DEFAULT 'High';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_key VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN local_time_zone VARCHAR(30);
ALTER TABLE departments ADD COLUMN support_line_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN storage_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_externally_audited BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN key_card_id_range VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_consumption_units INTEGER;
ALTER TABLE departments ADD COLUMN environmental_compliance_rating INTEGER;
ALTER TABLE departments ADD COLUMN heating_system_id INTEGER;
ALTER TABLE departments ADD COLUMN security_camera_count INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_system_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN door_lock_code VARCHAR(15);
ALTER TABLE departments ADD COLUMN is_open_plan BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN electrical_load_kw NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN server_room_id INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN reception_desk_present BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN primary_fire_extinguisher_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_restricted_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cleaning_service_days_per_week INTEGER;
ALTER TABLE departments ADD COLUMN waste_disposal_bin_count INTEGER;
ALTER TABLE departments ADD COLUMN is_energy_star_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN lobby_monitor_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_wifi_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN has_kitchen_facilities BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE departments ADD COLUMN building_security_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_air_conditioned BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN backup_generator_status VARCHAR(15);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE departments ADD COLUMN is_smart_office BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_handicapped_accessible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_maintenance_schedule VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_bandwidth_gbps NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN has_meeting_rooms BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_eco_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN access_control_type VARCHAR(15);
ALTER TABLE departments ADD COLUMN is_public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN is_lease_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN utility_provider_id INTEGER;
ALTER TABLE departments ADD COLUMN cafeteria_available BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN has_server_rack_cooling BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_layout_plan_id INTEGER;
ALTER TABLE departments ADD COLUMN security_level_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN primary_utility_provider_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN total_workstation_capacity INTEGER;
ALTER TABLE departments ADD COLUMN office_cleaning_shift_time VARCHAR(15);
ALTER TABLE departments ADD COLUMN has_backup_power BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_entry_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_safety_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN has_keycard_access_log BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN heating_system_last_serviced_date DATE;
ALTER TABLE departments ADD COLUMN facility_maintenance_provider_id INTEGER;
ALTER TABLE departments ADD COLUMN is_office_temperature_controlled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN ventilation_filter_change_due_date DATE;
ALTER TABLE departments ADD COLUMN fire_safety_training_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_insurance_policy_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN has_backup_generator_fuel_level_monitoring BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN security_camera_last_audit_date DATE;
ALTER TABLE departments ADD COLUMN facility_entry_security_protocol_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_access_badge_type VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_cleaning_service_provider_id INTEGER;
ALTER TABLE departments ADD COLUMN has_backup_power_generator_monitoring BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fire_safety_inspection_due_date DATE;
ALTER TABLE departments ADD COLUMN facility_access_management_system_id INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_system_maintenance_interval_months INTEGER;
ALTER TABLE departments ADD COLUMN office_temperature_control_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_fire_safety_rating_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN facility_security_audit_date DATE;
ALTER TABLE departments ADD COLUMN office_cleaning_schedule_details TEXT;
ALTER TABLE departments ADD COLUMN building_maintenance_contract_id INTEGER;
ALTER TABLE departments ADD COLUMN heating_system_last_serviced_by_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_extinguisher_last_check_date DATE;
ALTER TABLE departments ADD COLUMN office_entry_security_monitoring_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN facility_maintenance_provider_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN backup_generator_fuel_level_monitoring_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN facility_management_system_version_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN environmental_compliance_rating_score INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_system_check_date DATE;
ALTER TABLE departments ADD COLUMN office_security_protocol_compliance_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN energy_efficiency_management_system_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_facility_compliance_review_date DATE;
ALTER TABLE departments ADD COLUMN facility_maintenance_compliance_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_compliance_check_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_security_compliance_review_date DATE;
ALTER TABLE departments ADD COLUMN facility_management_compliance_review_date DATE;
ALTER TABLE departments ADD COLUMN building_facility_management_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_management_compliance_final_review_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_compliance_final_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN facility_management_final_compliance_review_date DATE;
ALTER TABLE departments ADD COLUMN facility_compliance_review_final_status_code VARCHAR(10)