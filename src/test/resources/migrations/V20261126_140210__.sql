DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS geographical_regions;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_read_only;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE geographical_regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(255) NOT NULL,
    continent_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE organization_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INTEGER,
    region_id INTEGER REFERENCES geographical_regions(region_id),
    unit_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_enabled BOOLEAN DEFAULT TRUE,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    role_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_value TEXT,
    modified_by VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_accounts(user_id),
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    target_id INTEGER,
    log_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    unit_id INTEGER REFERENCES organization_units(unit_id),
    manager_id INTEGER REFERENCES user_accounts(user_id),
    dept_budget DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_accounts(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    budget_limit DECIMAL(15, 2),
    status VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_accounts(user_id),
    role_assignment VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_accounts(user_id),
    task_title VARCHAR(255),
    task_priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
INSERT INTO geographical_regions (region_name, continent_code) VALUES ('North America', 'NA'), ('Europe', 'EU'), ('Asia', 'AS'), ('South America', 'SA'), ('Africa', 'AF');
INSERT INTO user_roles (role_name, role_description) VALUES ('Admin', 'Full access'), ('Manager', 'Department oversight'), ('Staff', 'Standard user'), ('Guest', 'Limited read access');
INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_LOGIN_ATTEMPTS', '5'), ('MAINTENANCE_MODE', 'FALSE'), ('THEME', 'DARK'), ('SESSION_TIMEOUT', '3600'), ('ENABLE_NOTIFICATIONS', 'TRUE');
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS address_line1 VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20) DEFAULT 'PRIVATE';
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS office_phone VARCHAR(20);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS head_office_address TEXT;
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS timezone_offset VARCHAR(10);
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS currency_code CHAR(3);
ALTER TABLE user_roles ADD COLUMN IF NOT EXISTS permissions_json TEXT;
ALTER TABLE system_configurations ADD COLUMN IF NOT EXISTS environment_type VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN IF NOT EXISTS last_updated_by VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_clearance_required INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_revoked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS secondary_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS mission_statement TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS dept_color_code VARCHAR(7);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS website_url TEXT;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS is_public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS language_primary VARCHAR(50);
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS language_secondary VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS profile_bio TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_roles ADD COLUMN IF NOT EXISTS is_system_defined BOOLEAN DEFAULT FALSE;
ALTER TABLE user_roles ADD COLUMN IF NOT EXISTS hierarchy_level INTEGER DEFAULT 0;
ALTER TABLE system_configurations ADD COLUMN IF NOT EXISTS validation_rule TEXT;
ALTER TABLE system_configurations ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_path TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS transaction_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS display_order INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tag_labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS linkedin_profile TEXT;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS home_address_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS overhead_percentage DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS operational_timezone VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS fiscal_year_start INTEGER DEFAULT 1;
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS climate_type VARCHAR(50);
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS population_density DECIMAL(10, 2);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS preferred_locale VARCHAR(10);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_roles ADD COLUMN IF NOT EXISTS alias_name VARCHAR(50);
ALTER TABLE user_roles ADD COLUMN IF NOT EXISTS requires_mfa BOOLEAN DEFAULT FALSE;
ALTER TABLE system_configurations ADD COLUMN IF NOT EXISTS is_editable BOOLEAN DEFAULT TRUE;
ALTER TABLE system_configurations ADD COLUMN IF NOT EXISTS min_version_required VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS server_node_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS database_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_workflow_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS comments TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_cost DECIMAL(15, 2);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS certification_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS backup_manager_id INTEGER REFERENCES user_accounts(user_id);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS unit_head_id INTEGER REFERENCES user_accounts(user_id);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS internal_code_prefix VARCHAR(10);
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS altitude_meters INTEGER;
ALTER TABLE geographical_regions ADD COLUMN IF NOT EXISTS surface_area_sq_km DECIMAL(15, 2);