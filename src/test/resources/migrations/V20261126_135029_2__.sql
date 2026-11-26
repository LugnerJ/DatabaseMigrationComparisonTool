DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS sensor_readings;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_employee_id INT
);
CREATE TABLE project_members (
    project_id INT,
    employee_id INT,
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours FLOAT,
    actual_hours FLOAT
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    affected_row_id INT,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE category_metadata (
    id SERIAL PRIMARY KEY,
    category_code VARCHAR(50),
    display_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP
);
CREATE TABLE warehouses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    capacity INT
);
CREATE TABLE inventory_items (
    id SERIAL PRIMARY KEY,
    warehouse_id INT,
    item_name VARCHAR(255),
    quantity INT,
    threshold_limit INT
);
CREATE TABLE sensor_readings (
    id SERIAL PRIMARY KEY,
    sensor_id INT,
    reading_value FLOAT,
    recorded_at TIMESTAMP
);
CREATE TABLE system_configurations (
    key_name VARCHAR(255) PRIMARY KEY,
    value_data VARCHAR(1024),
    is_protected BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 450000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building E', 250000.00);
INSERT INTO warehouses (name, capacity) VALUES ('North Hub', 10000);
INSERT INTO warehouses (name, capacity) VALUES ('South Hub', 5000);
INSERT INTO warehouses (name, capacity) VALUES ('West Hub', 7500);
INSERT INTO system_configurations (key_name, value_data, is_protected) VALUES ('maintenance_mode', 'false', TRUE);
INSERT INTO system_configurations (key_name, value_data, is_protected) VALUES ('log_level', 'info', FALSE);
INSERT INTO system_configurations (key_name, value_data, is_protected) VALUES ('max_connections', '100', TRUE);
INSERT INTO system_configurations (key_name, value_data, is_protected) VALUES ('session_timeout', '3600', FALSE);
INSERT INTO system_configurations (key_name, value_data, is_protected) VALUES ('api_version', 'v1.2.0', FALSE);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN sku VARCHAR(100);
ALTER TABLE sensor_readings ADD COLUMN device_type VARCHAR(50);
ALTER TABLE warehouses ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE category_metadata ADD COLUMN parent_id INT;
ALTER TABLE system_configurations ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE inventory_items ADD COLUMN supplier_id INT;
ALTER TABLE sensor_readings ADD COLUMN is_calibrated BOOLEAN;
ALTER TABLE warehouses ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE category_metadata ADD COLUMN version INT;
ALTER TABLE system_configurations ADD COLUMN env_type VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE inventory_items ADD COLUMN location_bin VARCHAR(50);
ALTER TABLE sensor_readings ADD COLUMN battery_level INT;
ALTER TABLE warehouses ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE category_metadata ADD COLUMN slug VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN progress_pct FLOAT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE inventory_items ADD COLUMN min_stock INT;
ALTER TABLE sensor_readings ADD COLUMN error_code INT;
ALTER TABLE warehouses ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE category_metadata ADD COLUMN sort_order INT;
ALTER TABLE system_configurations ADD COLUMN retry_count INT;
ALTER TABLE employee_profiles ADD COLUMN vacation_days INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE inventory_items ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE sensor_readings ADD COLUMN precision_value FLOAT;
ALTER TABLE warehouses ADD COLUMN alarm_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE category_metadata ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN heartbeat_interval INT;
ALTER TABLE employee_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INT;
ALTER TABLE inventory_items ADD COLUMN unit_measure VARCHAR(20);
ALTER TABLE sensor_readings ADD COLUMN unit_of_measure VARCHAR(20);
ALTER TABLE warehouses ADD COLUMN floor_count INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE audit_logs ADD COLUMN payload TEXT;
ALTER TABLE category_metadata ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN secret_key_hash VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN phase_id INT;
ALTER TABLE inventory_items ADD COLUMN reorder_point INT;
ALTER TABLE sensor_readings ADD COLUMN signal_strength INT;
ALTER TABLE warehouses ADD COLUMN loading_dock_count INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE category_metadata ADD COLUMN meta_description VARCHAR(500);
ALTER TABLE system_configurations ADD COLUMN timeout_ms INT;
ALTER TABLE employee_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE inventory_items ADD COLUMN storage_temp FLOAT;
ALTER TABLE sensor_readings ADD COLUMN firmware_version VARCHAR(20);
ALTER TABLE warehouses ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN org_unit VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_parent VARCHAR(255);
ALTER TABLE category_metadata ADD COLUMN keywords TEXT;
ALTER TABLE system_configurations ADD COLUMN max_retries INT;
ALTER TABLE employee_profiles ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE inventory_items ADD COLUMN package_type VARCHAR(50);
ALTER TABLE sensor_readings ADD COLUMN data_quality_score FLOAT;
ALTER TABLE warehouses ADD COLUMN iso_certification VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_alloc_ratio FLOAT;
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE category_metadata ADD COLUMN external_link VARCHAR(500);
ALTER TABLE system_configurations ADD COLUMN feature_flags TEXT;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE inventory_items ADD COLUMN shelf_life_days INT;
ALTER TABLE sensor_readings ADD COLUMN raw_payload TEXT;
ALTER TABLE warehouses ADD COLUMN has_refrigeration BOOLEAN;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN http_method VARCHAR(10);
ALTER TABLE category_metadata ADD COLUMN created_by VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN cache_duration_secs INT;
ALTER TABLE employee_profiles ADD COLUMN team_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category_id INT;
ALTER TABLE inventory_items ADD COLUMN handling_instructions TEXT;
ALTER TABLE sensor_readings ADD COLUMN reading_metadata TEXT;
ALTER TABLE warehouses ADD COLUMN access_code VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE category_metadata ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN monitoring_enabled BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE inventory_items ADD COLUMN tags TEXT;
ALTER TABLE sensor_readings ADD COLUMN tags TEXT;
ALTER TABLE warehouses ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN tags TEXT;
ALTER TABLE audit_logs ADD COLUMN tags TEXT;
ALTER TABLE category_metadata ADD COLUMN tags TEXT;
ALTER TABLE system_configurations ADD COLUMN tags TEXT