DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_number INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_text TEXT,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level VARCHAR(50),
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    manager_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER,
    tags TEXT[],
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_level VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_tester_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN system_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN work_hours_scheduled INTEGER;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN hq_phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_vendor_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE departments ADD COLUMN next_review_period DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_notes TEXT;
ALTER TABLE departments ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN carbon_offset_id INTEGER;
ALTER TABLE departments ADD COLUMN public_access_allowed BOOLEAN;
ALTER TABLE departments ADD COLUMN digital_signature_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN routing_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN swift_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN payroll_cycle_id INTEGER;
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_classification VARCHAR(100);
ALTER TABLE departments ADD COLUMN industry_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN local_tax_jurisdiction VARCHAR(100);
ALTER TABLE departments ADD COLUMN regulatory_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE departments ADD COLUMN archive_status BOOLEAN;
ALTER TABLE departments ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_audit_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN quality_assurance_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN knowledge_base_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN support_ticket_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN disaster_recovery_site VARCHAR(100);
ALTER TABLE departments ADD COLUMN server_uptime_goal FLOAT;
ALTER TABLE departments ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE departments ADD COLUMN resource_allocation_method VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE departments ADD COLUMN overhead_rate FLOAT;
ALTER TABLE departments ADD COLUMN profit_center_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_sales_tax_rate FLOAT;
ALTER TABLE departments ADD COLUMN export_control_classification VARCHAR(50)