DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    priority SMALLINT,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completion_percentage SMALLINT,
    category VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    hours_allocated INTEGER,
    assigned_date DATE
);
CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT manager_role TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN driving_license_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE departments ADD COLUMN waste_management_zone VARCHAR(10);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_contractor_id INTEGER;
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_budget_allocated INTEGER;
ALTER TABLE tasks ADD COLUMN hardware_requirement VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN elevator_access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN hardware_asset_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN debug_log_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_office_ip VARCHAR(50);
ALTER TABLE departments ADD COLUMN parking_permit_prefix VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_audit_date DATE;
ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_bracket_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN coffee_machine_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN carbon_footprint_index NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN security_training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE projects ADD COLUMN intellectual_property_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN kitchen_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN proprietary_data_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20)