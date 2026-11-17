DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(100),
    extension_number INTEGER
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    dept_id INTEGER REFERENCES departments(dept_id),
    join_date DATE DEFAULT CURRENT_DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(512),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    owner_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50) DEFAULT 'planning',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contribution_weight FLOAT DEFAULT 1.0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    created_by INTEGER REFERENCES user_profiles(user_id)
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_user;

INSERT INTO departments (dept_id, dept_name, dept_code, manager_name, budget, office_location) VALUES (1, 'Engineering', 'ENG', 'Alice Smith', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, manager_name, budget, office_location) VALUES (2, 'Marketing', 'MKT', 'Bob Jones', 250000.00, 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, manager_name, budget, office_location) VALUES (3, 'Human Resources', 'HR', 'Charlie Brown', 100000.00, 'Building C');
INSERT INTO departments (dept_id, dept_name, dept_code, manager_name, budget, office_location) VALUES (4, 'Sales', 'SLS', 'Diana Prince', 300000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, manager_name, budget, office_location) VALUES (5, 'Research', 'RND', 'Edward Norton', 750000.00, 'Building D');

INSERT INTO user_profiles (username, email, full_name, dept_id, is_admin) VALUES ('john_doe', 'john@example.com', 'John Doe', 1, TRUE);
INSERT INTO user_profiles (username, email, full_name, dept_id, is_admin) VALUES ('jane_smith', 'jane@example.com', 'Jane Smith', 2, FALSE);
INSERT INTO user_profiles (username, email, full_name, dept_id, is_admin) VALUES ('mike_ross', 'mike@example.com', 'Mike Ross', 4, FALSE);

INSERT INTO projects (project_name, description, start_date, budget_allocated, owner_id, status) VALUES ('Project Alpha', 'Development of new core engine', '2023-01-01', 100000.00, 1, 'in-progress');
INSERT INTO projects (project_name, description, start_date, budget_allocated, owner_id, status) VALUES ('Project Beta', 'Global marketing outreach', '2023-03-15', 50000.00, 2, 'planning');

ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_major INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50) DEFAULT 'internal';
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN archive_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_encrypted BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN traffic_volume_estimate INTEGER;
ALTER TABLE projects ADD COLUMN load_balancer_config TEXT;
ALTER TABLE projects ADD COLUMN api_gateway_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN database_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN failover_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN backup_frequency_minutes INTEGER DEFAULT 60;
ALTER TABLE projects ADD COLUMN monitoring_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sla_percentage DECIMAL(5, 2) DEFAULT 99.9;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);

ALTER TABLE user_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN keyboard_layout VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN software_license_key VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN training_completion_date DATE;
ALTER TABLE user_profiles ADD COLUMN certifications TEXT[];
ALTER TABLE user_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN allergies TEXT;
ALTER TABLE user_profiles ADD COLUMN medical_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN blood_donor BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN volunteer_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN annual_leave_days INTEGER DEFAULT 20;
ALTER TABLE user_profiles ADD COLUMN sick_leave_days INTEGER DEFAULT 10;
ALTER TABLE user_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_weight DECIMAL(3, 2) DEFAULT 1.00;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN retry_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN timeout_seconds INTEGER DEFAULT 300;
ALTER TABLE project_tasks ADD COLUMN logs_path VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN shell_script_path VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN environment_variables TEXT;
ALTER TABLE project_tasks ADD COLUMN cpu_limit_milli_cores INTEGER DEFAULT 100;
ALTER TABLE project_tasks ADD COLUMN memory_limit_mb INTEGER DEFAULT 256;
ALTER TABLE project_tasks ADD COLUMN disk_io_limit_mbps INTEGER DEFAULT 50;
ALTER TABLE project_tasks ADD COLUMN network_bandwidth_limit_mbps INTEGER DEFAULT 100;
ALTER TABLE project_tasks ADD COLUMN container_image VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN git_repository_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN commit_hash VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN static_analysis_result VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN security_scan_result VARCHAR(50);