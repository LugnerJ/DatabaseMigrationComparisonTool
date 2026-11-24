DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    deadline DATE,
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) 
VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) 
VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000);

INSERT INTO projects (owner_id, title, description, deadline, priority) 
VALUES (1, 'Database Migration', 'Migrate legacy data to Postgres 16', '2024-12-31', 1);

INSERT INTO tasks (project_id, title, status, assigned_to, estimated_hours) 
VALUES (1, 'Schema design', 'IN_PROGRESS', 1, 40);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN pension_fund_account VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN equipment_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN equipment_phone_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN key_fob_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN mail_stop_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN relocation_package_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN project_tags TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_page_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(20);
ALTER TABLE employees ADD COLUMN title_prefix VARCHAR(20);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_coffee_brand VARCHAR(100);
ALTER TABLE employees ADD COLUMN workspace_preferences TEXT;
ALTER TABLE employees ADD COLUMN hardware_preferences TEXT;
ALTER TABLE employees ADD COLUMN accessibility_requirements TEXT;
ALTER TABLE employees ADD COLUMN dietary_allergies TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_medical_info TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_health_check DATE;
ALTER TABLE employees ADD COLUMN vision_check_date DATE;
ALTER TABLE employees ADD COLUMN eye_prescription VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN resume_blob_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_image_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_reference VARCHAR(255)