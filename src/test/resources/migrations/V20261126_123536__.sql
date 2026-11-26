DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    budget NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'OPEN',
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    user_name VARCHAR(100),
    table_affected VARCHAR(50),
    record_id INTEGER
);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, budget) VALUES (1001, 'Cloud Migration', '2023-01-01', 101, 250000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (1, 1001, 102, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, status, assigned_to) VALUES (5001, 1001, 'Setup CI/CD', 1, 'IN_PROGRESS', 102);
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT ON audit_logs TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_children BOOLEAN;
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN review_score INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN fingerprint_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN medical_conditions TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN signature_image_path TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN exit_reason TEXT;
ALTER TABLE employees ADD COLUMN status_updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN row_version INTEGER;
ALTER TABLE employees ADD COLUMN is_archived BOOLEAN;
ALTER TABLE employees ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN migration_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN source_system_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_sync_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE employees ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN deleted_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN comment_field TEXT;
ALTER TABLE employees ADD COLUMN internal_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN external_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN temporary_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_access_required BOOLEAN;
ALTER TABLE employees ADD COLUMN wifi_access_required BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_permit_required BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_required BOOLEAN;
ALTER TABLE employees ADD COLUMN canteen_access_required BOOLEAN;
ALTER TABLE employees ADD COLUMN library_access_required BOOLEAN;
ALTER TABLE employees ADD COLUMN printing_quota INTEGER;
ALTER TABLE employees ADD COLUMN training_budget_annual NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN meal_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN hardware_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vesting_period_months INTEGER;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN driving_license_expiry DATE;
ALTER TABLE employees ADD COLUMN language_proficiency_level VARCHAR(20)