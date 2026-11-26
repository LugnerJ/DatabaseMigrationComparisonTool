DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'New York');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'London');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Tokyo');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Berlin');
INSERT INTO departments (dept_name, location) VALUES ('Operations', 'San Francisco');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 82000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Robert', 'Brown', 'robert.b@corp.com', 68000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Emily', 'Davis', 'emily.d@corp.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Michael', 'Wilson', 'mike.w@corp.com', 72000);

INSERT INTO projects (project_name, budget, start_date, dept_id) VALUES ('Alpha Strategy', 500000, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, dept_id) VALUES ('Beta Launch', 250000, '2023-02-15', 2);
INSERT INTO projects (project_name, budget, start_date, dept_id) VALUES ('Gamma System', 750000, '2023-03-10', 1);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Requirement Gathering', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'System Architecture', 2, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Market Analysis', 1, 30);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN medical_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(15);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(100);
ALTER TABLE employees ADD COLUMN equipment_assigned BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE employees ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employees ADD COLUMN tertiary_skillset TEXT;
ALTER TABLE employees ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_media_profile_url TEXT;
ALTER TABLE employees ADD COLUMN corporate_credit_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marriage_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN children_count INTEGER;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN bonus_tier VARCHAR(10);
ALTER TABLE employees ADD COLUMN direct_report_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN has_security_training BOOLEAN;
ALTER TABLE employees ADD COLUMN key_card_access_id INTEGER;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_notification_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_background_check_date DATE;