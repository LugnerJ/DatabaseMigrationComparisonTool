DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city_name VARCHAR(255) NOT NULL,
    country_code CHAR(2) NOT NULL,
    building_code VARCHAR(50),
    floor_number INTEGER,
    postal_code VARCHAR(20),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    timezone_offset INTERVAL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_of_department VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    department_type VARCHAR(50),
    office_id INTEGER REFERENCES office_locations(location_id),
    established_date DATE,
    contact_email VARCHAR(255),
    internal_extension INTEGER,
    priority_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    total_estimated_hours INTEGER,
    manager_name VARCHAR(150),
    client_name VARCHAR(150),
    contract_value NUMERIC(18, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    hire_date DATE,
    job_title VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    employment_type VARCHAR(50),
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(50),
    social_security_number_masked VARCHAR(20),
    performance_score INTEGER,
    years_of_service INTEGER,
    has_remote_access BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    task_description TEXT,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    priority VARCHAR(20),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50),
    completion_percentage INTEGER,
    is_recurring BOOLEAN,
    category_label VARCHAR(100),
    resource_requirement_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN,
    assignment_notes TEXT,
    reporting_manager_id INTEGER,
    security_clearance_level INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON office_locations TO project_manager;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON employee_tasks TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;
GRANT SELECT ON office_locations TO staff_member;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN alternate_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN educational_background TEXT;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN account_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN resignation_notice_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN former_employer_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN dependency_list TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact_list TEXT;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN technical_stack_description TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN database_connection_string VARCHAR(1000);
ALTER TABLE projects ADD COLUMN encryption_protocol VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_retention_policy VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window_time VARCHAR(100);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN container_image_repo VARCHAR(500);
ALTER TABLE projects ADD COLUMN ci_cd_pipeline_id VARCHAR(200);
ALTER TABLE projects ADD COLUMN qa_approval_status BOOLEAN;
ALTER TABLE projects ADD COLUMN release_version_history TEXT;
ALTER TABLE projects ADD COLUMN post_mortem_report_url VARCHAR(500)