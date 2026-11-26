DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_code VARCHAR(10) NOT NULL,
    building_name VARCHAR(100),
    floor_number INTEGER,
    room_capacity INTEGER,
    security_clearance_level INTEGER,
    has_fiber_optic BOOLEAN DEFAULT TRUE,
    last_inspection_date DATE,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    region_code VARCHAR(5)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    priority_rank INTEGER,
    deadline_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_label VARCHAR(20),
    parent_project_id INTEGER,
    budget_code VARCHAR(20)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    reviewer_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_type VARCHAR(30),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    performance_rating INTEGER,
    supervisor_notes TEXT
);

INSERT INTO office_locations (office_code, building_name, floor_number, room_capacity, security_clearance_level, last_inspection_date, contact_email) 
VALUES ('HQ-01', 'Central Tower', 1, 50, 5, '2023-01-15', 'admin@hq.com');

INSERT INTO departments (dept_name, budget_allocation, is_active, created_at, region_code) 
VALUES ('Engineering', 500000.00, TRUE, CURRENT_TIMESTAMP, 'US-E');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, dept_id, years_of_service) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2020-05-01', 95000, 'Senior Developer', 1, 4);

INSERT INTO project_metadata (project_name, priority_rank, deadline_date, estimated_hours, status_label, budget_code) 
VALUES ('Database Migration', 1, '2024-12-31', 200, 'In Progress', 'BUD-2024-001');

INSERT INTO employee_tasks (emp_id, project_id, task_description, complexity_score, reviewer_name) 
VALUES (1, 1, 'Complete SQL schema design', 8, 'Jane Smith');

INSERT INTO project_assignments (emp_id, project_id, role_type, allocation_percentage, start_date, performance_rating) 
VALUES (1, 1, 'Lead', 100, '2023-10-01', 5);

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status_code CHAR(1);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(128);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_working_hours VARCHAR(20);
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_permissions TEXT;
ALTER TABLE employees ADD COLUMN dietary_preferences VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_medical_notes TEXT;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(30);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_latitude DECIMAL(9,6);
ALTER TABLE employees ADD COLUMN home_longitude DECIMAL(9,6);
ALTER TABLE employees ADD COLUMN has_company_vehicle BOOLEAN;
ALTER TABLE employees ADD COLUMN vehicle_license_plate VARCHAR(15);
ALTER TABLE employees ADD COLUMN social_media_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN jira_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_user_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN outlook_calendar_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language_code CHAR(2);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN profile_image_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN parking_access_level INTEGER;
ALTER TABLE employees ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE employees ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_park_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_id INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN standing_desk_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN docking_station_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_profile_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_cloud_region VARCHAR(20);
ALTER TABLE employees ADD COLUMN default_db_instance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_qa_question_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_qa_answer_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_qa_question_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_qa_answer_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_password_change_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN two_factor_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN login_failure_count INTEGER;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN account_expiration_date DATE;
ALTER TABLE employees ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN updated_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN record_version_number INTEGER;
ALTER TABLE employees ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN migration_batch_id VARCHAR(50)