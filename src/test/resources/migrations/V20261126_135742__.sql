DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    dept_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role_title VARCHAR(100),
    performance_score INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    lead_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN dev_notes TEXT;
ALTER TABLE tasks ADD COLUMN retest_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN component_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE tasks ADD COLUMN merge_request_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN staging_url VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN signature VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN browser_info TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN response_time_ms INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN secret_budget_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_tags VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN software_license_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_level_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_manager_approval BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN daily_standup_participation BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN desk_location_id VARCHAR(50)