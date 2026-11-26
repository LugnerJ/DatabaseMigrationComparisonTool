DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS application_metadata;
DROP TABLE IF EXISTS category_mapping;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS location_zones;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_body TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100),
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    updated_by VARCHAR(100)
);

CREATE TABLE application_metadata (
    meta_id SERIAL PRIMARY KEY,
    version_name VARCHAR(50),
    release_date DATE,
    is_stable BOOLEAN,
    build_number INTEGER
);

CREATE TABLE category_mapping (
    mapping_id SERIAL PRIMARY KEY,
    category_code VARCHAR(20),
    internal_name VARCHAR(100),
    active_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    item_label VARCHAR(255),
    stock_count INTEGER,
    min_threshold INTEGER,
    reorder_level INTEGER
);

CREATE TABLE location_zones (
    zone_id SERIAL PRIMARY KEY,
    zone_name VARCHAR(100),
    capacity_limit INTEGER,
    is_secure BOOLEAN
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'sysadmin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('max_connections', '100', 'sysadmin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('api_timeout', '30000', 'sysadmin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('log_level', 'info', 'sysadmin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('environment', 'production', 'sysadmin');

INSERT INTO application_metadata (version_name, release_date, is_stable, build_number) VALUES ('1.0.0', '2023-01-01', TRUE, 1001);
INSERT INTO application_metadata (version_name, release_date, is_stable, build_number) VALUES ('1.1.0', '2023-06-01', TRUE, 1050);
INSERT INTO application_metadata (version_name, release_date, is_stable, build_number) VALUES ('1.2.0', '2023-12-01', TRUE, 1100);

INSERT INTO category_mapping (category_code, internal_name, active_flag) VALUES ('CAT01', 'Hardware', TRUE);
INSERT INTO category_mapping (category_code, internal_name, active_flag) VALUES ('CAT02', 'Software', TRUE);
INSERT INTO category_mapping (category_code, internal_name, active_flag) VALUES ('CAT03', 'Network', TRUE);
INSERT INTO category_mapping (category_code, internal_name, active_flag) VALUES ('CAT04', 'Cloud', TRUE);
INSERT INTO category_mapping (category_code, internal_name, active_flag) VALUES ('CAT05', 'Security', TRUE);

INSERT INTO location_zones (zone_name, capacity_limit, is_secure) VALUES ('North-Rack-A', 50, TRUE);
INSERT INTO location_zones (zone_name, capacity_limit, is_secure) VALUES ('South-Rack-B', 50, TRUE);
INSERT INTO location_zones (zone_name, capacity_limit, is_secure) VALUES ('East-Rack-C', 30, FALSE);
INSERT INTO location_zones (zone_name, capacity_limit, is_secure) VALUES ('West-Rack-D', 30, FALSE);

INSERT INTO inventory_items (sku, item_label, stock_count, min_threshold, reorder_level) VALUES ('SKU-001', 'Server Rack 1U', 10, 2, 5);
INSERT INTO inventory_items (sku, item_label, stock_count, min_threshold, reorder_level) VALUES ('SKU-002', 'Network Switch 48p', 5, 1, 2);
INSERT INTO inventory_items (sku, item_label, stock_count, min_threshold, reorder_level) VALUES ('SKU-003', 'Fiber Patch Cable', 100, 20, 50);
INSERT INTO inventory_items (sku, item_label, stock_count, min_threshold, reorder_level) VALUES ('SKU-004', 'Power Cable', 200, 50, 100);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE application_metadata ADD COLUMN patch_notes TEXT;
ALTER TABLE category_mapping ADD COLUMN parent_category_code VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE location_zones ADD COLUMN physical_address TEXT;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO audit_logs (actor_name, action_type, table_affected, severity_level, details) VALUES ('admin', 'CREATE', 'all', 'high', 'Database Schema Initialization Completed');