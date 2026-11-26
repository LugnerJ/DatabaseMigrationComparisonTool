DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_date DATE,
    hours_per_week NUMERIC(5, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'London', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@example.com', '2019-11-05', 78000.00, 2);

INSERT INTO projects (project_id, project_name, description, start_date, budget_allocated, manager_id, status) VALUES (501, 'Alpha', 'System Migration', '2023-01-01', 50000.00, 101, 'In Progress');
INSERT INTO projects (project_id, project_name, description, start_date, budget_allocated, manager_id, status) VALUES (502, 'Beta', 'Cloud Infrastructure', '2023-06-01', 75000.00, 102, 'Planned');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, complexity_score) VALUES (1001, 501, 'Setup DB', 101, '2023-02-01', 20.00, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, complexity_score) VALUES (1002, 501, 'Write API', 102, '2023-02-15', 40.00, 8);

INSERT INTO project_members (assignment_id, project_id, emp_id, role_assigned, joined_date) VALUES (1, 501, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_assigned, joined_date) VALUES (2, 501, 102, 'Dev', '2023-01-02');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN office_desk VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN secret_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE employees ADD COLUMN password_expiry DATE;
ALTER TABLE employees ADD COLUMN terms_accepted BOOLEAN;
ALTER TABLE employees ADD COLUMN email_notifications BOOLEAN;
ALTER TABLE employees ADD COLUMN sms_notifications BOOLEAN;
ALTER TABLE employees ADD COLUMN push_notifications BOOLEAN;
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN locale VARCHAR(10);
ALTER TABLE employees ADD COLUMN display_density VARCHAR(20);
ALTER TABLE employees ADD COLUMN auto_save_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN interests TEXT;
ALTER TABLE employees ADD COLUMN public_profile BOOLEAN;
ALTER TABLE employees ADD COLUMN custom_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN status_emoji VARCHAR(10);
ALTER TABLE employees ADD COLUMN presence_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_hours_start TIME;
ALTER TABLE employees ADD COLUMN work_hours_end TIME;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_left INTEGER;
ALTER TABLE employees ADD COLUMN peer_feedback_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN manager_feedback_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN self_assessment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN equipment_id_list TEXT;
ALTER TABLE employees ADD COLUMN software_access_list TEXT;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE employees ADD COLUMN next_of_kin_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN next_of_kin_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN next_of_kin_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN major_subject VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN technical_skills TEXT;
ALTER TABLE employees ADD COLUMN soft_skills TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_ratio NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN travel_willingness_percentage INTEGER;
ALTER TABLE employees ADD COLUMN mobility_scope VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_type VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_agreement_date DATE;
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN nda_signed BOOLEAN;