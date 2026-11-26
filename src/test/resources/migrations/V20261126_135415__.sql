DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS system_admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    region_code INTEGER,
    internal_phone_extension VARCHAR(20)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    manager_id INTEGER,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    resource_type VARCHAR(100),
    quantity INTEGER,
    last_maintenance_date DATE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON employee_performance TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO system_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO system_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO system_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO system_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO system_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO system_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO system_admin_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE projects ADD COLUMN project_documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_mailing_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN secondary_contact_person VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE department_resources ADD COLUMN purchase_price NUMERIC(15,2);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_billable_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_pass_level INTEGER;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_wing VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN promotion_readiness BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN asset_tag_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN completion_bonus_percentage NUMERIC(5,2)