DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    head_of_department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    office_number INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    social_security_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    date_of_birth DATE,
    blood_type VARCHAR(5),
    is_contractor BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    internal_code VARCHAR(50),
    is_public BOOLEAN DEFAULT TRUE,
    category VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    estimated_cost INTEGER,
    tags VARCHAR(255),
    is_billed BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    version_number INTEGER DEFAULT 1,
    environment VARCHAR(50)
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    author_id INTEGER REFERENCES employees(id),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_minutes INTEGER,
    status_snapshot VARCHAR(50),
    ip_address VARCHAR(45)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    allocation_percentage INTEGER,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN configuration_json TEXT;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN confluence_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN qa_verified_by INTEGER;
ALTER TABLE tasks ADD COLUMN verified_at TIMESTAMP;
ALTER TABLE task_logs ADD COLUMN change_type VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN previous_value TEXT;
ALTER TABLE task_logs ADD COLUMN new_value TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN capacity_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_period VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN compensation_adjustment NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE projects ADD COLUMN arch_diagram_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN design_file_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN threat_model_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_expires TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_locked BOOLEAN;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE tasks ADD COLUMN attachments_list TEXT;
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN display_order INTEGER;
ALTER TABLE tasks ADD COLUMN view_permissions VARCHAR(50);
ALTER TABLE tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN custom_theme_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN default_view_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN auto_archive_days INTEGER;
ALTER TABLE projects ADD COLUMN notify_on_change BOOLEAN;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN teams_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN discord_webhook_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;