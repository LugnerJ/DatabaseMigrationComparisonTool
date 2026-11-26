DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code CHAR(5) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    hours_worked DECIMAL(5, 2),
    log_date DATE,
    description TEXT
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON work_logs TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Research', 'RES01', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Development', 'DEV01', 750000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Operations', 'OPS01', 300000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Human Resources', 'HR001', 150000.00);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Sales', 'SAL01', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 2, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2019-03-22', 92000, 'Lead Researcher');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bjohnson@corp.com', 2, '2021-06-10', 70000, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'abrown@corp.com', 3, '2018-11-05', 65000, 'Operations Analyst');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 5, '2022-02-14', 60000, 'Sales Rep');

INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'active');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Data Warehouse', '2023-03-01', '2024-03-01', 2, 'active');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('HR Portal Upgrade', '2023-06-01', '2023-09-01', 3, 'planned');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Legacy Cleanup', '2023-07-01', '2023-12-01', 4, 'planned');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Security Audit', '2023-08-01', '2023-08-30', 1, 'active');

INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (2, 2, 'Data Scientist');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (3, 1, 'Backend Dev');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (4, 3, 'Project Coordinator');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (1, 5, 'Security Consultant');

INSERT INTO work_logs (emp_id, proj_id, hours_worked, log_date, description) VALUES (1, 1, 8.0, '2023-08-01', 'Refactored cloud logic');
INSERT INTO work_logs (emp_id, proj_id, hours_worked, log_date, description) VALUES (2, 2, 7.5, '2023-08-01', 'Modeled schema');
INSERT INTO work_logs (emp_id, proj_id, hours_worked, log_date, description) VALUES (3, 1, 8.0, '2023-08-01', 'Unit testing');
INSERT INTO work_logs (emp_id, proj_id, hours_worked, log_date, description) VALUES (4, 3, 4.0, '2023-08-01', 'Requirements gathering');
INSERT INTO work_logs (emp_id, proj_id, hours_worked, log_date, description) VALUES (1, 5, 4.0, '2023-08-02', 'Audit planning');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN transit_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_screening_date DATE;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating DECIMAL(3, 2);
ALTER TABLE employees ADD COLUMN manager_feedback TEXT;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(255);
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN year_of_graduation INTEGER;
ALTER TABLE employees ADD COLUMN major_subject VARCHAR(100);
ALTER TABLE employees ADD COLUMN thesis_title VARCHAR(255);
ALTER TABLE employees ADD COLUMN research_interests TEXT;
ALTER TABLE employees ADD COLUMN github_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentee_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_equipment TEXT;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_office_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_coffee_roast VARCHAR(50);
ALTER TABLE employees ADD COLUMN favorite_desk_toy VARCHAR(100);
ALTER TABLE employees ADD COLUMN volunteer_hours_ytd INTEGER;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN organ_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN child_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN pet_names TEXT;
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE employees ADD COLUMN travel_preferences TEXT;
ALTER TABLE employees ADD COLUMN bucket_list_items TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN zodiac_sign VARCHAR(20);
ALTER TABLE employees ADD COLUMN spirit_animal VARCHAR(50);
ALTER TABLE employees ADD COLUMN catchphrase VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_dish VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_plant_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN favorite_book VARCHAR(255);
ALTER TABLE employees ADD COLUMN spotify_playlist_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN shoe_size DECIMAL(3, 1);
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_season VARCHAR(20);
ALTER TABLE employees ADD COLUMN weekend_activity_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN commuting_podcast_preference VARCHAR(100)