DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS department_info;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS audit_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE department_info (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    manager_id INTEGER
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    employee_ref INTEGER REFERENCES employee_records(employee_id),
    department_ref INTEGER REFERENCES department_info(dept_id),
    role_title VARCHAR(100),
    employment_type VARCHAR(50)
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    project_status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES project_details(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_date TIMESTAMP
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(200),
    purchase_value NUMERIC(12, 2),
    acquisition_date DATE,
    depreciation_rate REAL
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    asset_ref INTEGER REFERENCES company_assets(asset_id),
    change_type VARCHAR(50),
    change_amount NUMERIC(12, 2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_ref INTEGER REFERENCES employee_records(employee_id),
    review_date DATE,
    rating INTEGER,
    reviewer_comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_ref INTEGER REFERENCES employee_records(employee_id),
    project_ref INTEGER REFERENCES project_details(project_id),
    hours_logged NUMERIC(8, 2),
    assignment_date DATE
);

GRANT SELECT, INSERT, UPDATE ON employee_records TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON department_info TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON department_staff TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_details TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_analyst;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_manager;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN years_experience INTEGER;
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);

ALTER TABLE department_info ADD COLUMN head_count_limit INTEGER;
ALTER TABLE department_info ADD COLUMN annual_budget_limit NUMERIC(15, 2);
ALTER TABLE department_info ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE department_info ADD COLUMN internal_phone_extension VARCHAR(20);
ALTER TABLE department_info ADD COLUMN cost_center_id VARCHAR(50);

ALTER TABLE project_details ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE project_details ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_details ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE project_details ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_details ADD COLUMN quality_assurance_protocol VARCHAR(200);

ALTER TABLE company_assets ADD COLUMN asset_tag_number VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE company_assets ADD COLUMN maintenance_schedule_months INTEGER;
ALTER TABLE company_assets ADD COLUMN last_serviced_date DATE;
ALTER TABLE company_assets ADD COLUMN current_assigned_employee_id INTEGER;

ALTER TABLE inventory_logs ADD COLUMN transaction_source VARCHAR(100);
ALTER TABLE inventory_logs ADD COLUMN authorization_code VARCHAR(100);
ALTER TABLE inventory_logs ADD COLUMN verified_by_id INTEGER;
ALTER TABLE inventory_logs ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE inventory_logs ADD COLUMN shipping_tracking_number VARCHAR(150);

ALTER TABLE employee_performance ADD COLUMN key_performance_indicator_score NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility_status BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN estimated_hours_required NUMERIC(8, 2);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements_text TEXT;

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN task_category_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval_timestamp TIMESTAMP;

ALTER TABLE department_staff ADD COLUMN start_time_of_day TIME;
ALTER TABLE department_staff ADD COLUMN end_time_of_day TIME;
ALTER TABLE department_staff ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN supervisor_id INTEGER;
ALTER TABLE department_staff ADD COLUMN secondary_department_id INTEGER;