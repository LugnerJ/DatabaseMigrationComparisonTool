DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    due_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO project_analyst;
GRANT SELECT ON departments TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;

INSERT INTO departments (department_id, department_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'Sales', 'Building B');
INSERT INTO departments (department_id, department_name, location) VALUES (3, 'Marketing', 'Building C');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) 
VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) 
VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) 
VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) 
VALUES (502, 'Market Expansion', '2023-06-01', '2024-06-01', 250000, 103);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours, due_date)
VALUES (1001, 501, 102, 'Database Schema Design', 1, 40, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours, due_date)
VALUES (1002, 501, 102, 'API Integration', 2, 80, '2023-04-20');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_id INT;
ALTER TABLE employees ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN dependents_count INT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_contribution_pct FLOAT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN sick_days_accrued INT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications VARCHAR(500);
ALTER TABLE employees ADD COLUMN languages_spoken VARCHAR(255);
ALTER TABLE employees ADD COLUMN military_service_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN total_years_experience INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN biometric_id_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN fitness_allowance_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_plan_level INT;
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount INT;
ALTER TABLE employees ADD COLUMN disability_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN stock_options_vested INT;
ALTER TABLE employees ADD COLUMN signing_bonus_amount INT;
ALTER TABLE employees ADD COLUMN annual_bonus_target_pct FLOAT;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN mentee_id INT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN has_keycard_access BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN password_last_reset_date DATE;
ALTER TABLE employees ADD COLUMN office_extension INT;
ALTER TABLE employees ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN works_weekends BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN expected_travel_percentage INT;
ALTER TABLE employees ADD COLUMN primary_location_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_location_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_from_home_limit_days INT;
ALTER TABLE employees ADD COLUMN laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INT;
ALTER TABLE employees ADD COLUMN keyboard_layout VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_external_mouse BOOLEAN;
ALTER TABLE employees ADD COLUMN has_standing_desk BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor INT;
ALTER TABLE employees ADD COLUMN desk_power_capacity_watts INT;
ALTER TABLE employees ADD COLUMN preferred_work_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_work_hours_end TIME;
ALTER TABLE employees ADD COLUMN timezone_offset_hours INT;
ALTER TABLE employees ADD COLUMN active_project_count INT;
ALTER TABLE employees ADD COLUMN billable_hours_target INT;
ALTER TABLE employees ADD COLUMN non_billable_hours_target INT;
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE employees ADD COLUMN department_head_id INT;
ALTER TABLE employees ADD COLUMN organizational_unit_id INT;
ALTER TABLE employees ADD COLUMN cost_center_id INT;
ALTER TABLE employees ADD COLUMN business_unit_id INT;
ALTER TABLE employees ADD COLUMN legal_entity_id INT;
ALTER TABLE employees ADD COLUMN payroll_region_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_age_target INT;
ALTER TABLE employees ADD COLUMN company_phone_model VARCHAR(100)