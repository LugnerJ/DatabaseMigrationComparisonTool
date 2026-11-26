DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 95000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 105000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@example.com', '2021-07-01', 80000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Brand Refresh', '2023-06-01', '2023-09-30', 'Completed');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-01-10', 5, 'Excellent performance.');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-01-10', 4, 'Very good technical skills.');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-01-10', 4, 'Creative approach to marketing.');
INSERT INTO audit_logs (table_name, operation, details) VALUES ('employees', 'INSERT', 'Added new employee John Doe');
INSERT INTO audit_logs (table_name, operation, details) VALUES ('employees', 'INSERT', 'Added new employee Jane Smith');
INSERT INTO audit_logs (table_name, operation, details) VALUES ('employees', 'INSERT', 'Added new employee Alice Brown');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_id VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN role TYPE VARCHAR(150);
ALTER TABLE employee_performance ALTER COLUMN rating TYPE SMALLINT;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN hire_date TO joined_date;
ALTER TABLE staff RENAME COLUMN is_active TO status_active;
ALTER TABLE staff ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE staff ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE staff ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE staff ADD COLUMN certification_date DATE;
ALTER TABLE staff ADD COLUMN performance_score INTEGER;
ALTER TABLE staff ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE staff ADD COLUMN remaining_vacation_days INTEGER;
ALTER TABLE staff ADD COLUMN office_id INTEGER;
ALTER TABLE staff ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE staff ADD COLUMN hardware_assigned TEXT;
ALTER TABLE staff ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE staff ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE staff ADD COLUMN retirement_fund_id VARCHAR(50);
ALTER TABLE staff ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE staff ADD COLUMN union_member BOOLEAN;
ALTER TABLE staff ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE staff ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE staff ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE staff ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE staff ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE staff ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE staff ADD COLUMN travel_preference VARCHAR(100);
ALTER TABLE staff ADD COLUMN assigned_parking_spot VARCHAR(20);
ALTER TABLE staff ADD COLUMN parking_fee_status BOOLEAN;
ALTER TABLE staff ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE staff ADD COLUMN facility_access_card_number VARCHAR(50);
ALTER TABLE staff ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE staff ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE staff ADD COLUMN library_access_id VARCHAR(50);
ALTER TABLE staff ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE staff ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE staff ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE staff ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE staff ADD COLUMN password_expiry_date DATE;
ALTER TABLE staff ADD COLUMN internal_wiki_access BOOLEAN;
ALTER TABLE staff ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE staff ADD COLUMN primary_project_id INTEGER;
ALTER TABLE staff ADD COLUMN department_head_approval BOOLEAN;
ALTER TABLE staff ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE staff ADD COLUMN industry_years_experience INTEGER;
ALTER TABLE staff ADD COLUMN highest_degree_earned VARCHAR(255);
ALTER TABLE staff ADD COLUMN university_name VARCHAR(255);
ALTER TABLE staff ADD COLUMN graduation_year INTEGER;
ALTER TABLE staff ADD COLUMN primary_skillset VARCHAR(500);
ALTER TABLE staff ADD COLUMN secondary_skillset VARCHAR(500);
ALTER TABLE staff ADD COLUMN annual_bonus_eligible BOOLEAN;
ALTER TABLE staff ADD COLUMN standard_working_hours_per_week NUMERIC(5, 2);
ALTER TABLE staff ADD COLUMN hourly_rate_if_contractor NUMERIC(10, 2);
ALTER TABLE staff ADD COLUMN payroll_bank_name VARCHAR(255);
ALTER TABLE staff ADD COLUMN account_number_last_four VARCHAR(4);
ALTER TABLE staff ADD COLUMN routing_number_last_four VARCHAR(4);
ALTER TABLE staff ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE staff ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE staff ADD COLUMN organ_donor BOOLEAN;
ALTER TABLE staff ADD COLUMN health_insurance_plan_id VARCHAR(100);
ALTER TABLE staff ADD COLUMN dental_insurance_plan_id VARCHAR(100);
ALTER TABLE staff ADD COLUMN vision_insurance_plan_id VARCHAR(100);
ALTER TABLE staff ADD COLUMN retirement_plan_contribution_pct NUMERIC(5, 2);
ALTER TABLE staff ADD COLUMN disability_insurance_status BOOLEAN;
ALTER TABLE staff ADD COLUMN life_insurance_coverage_amount NUMERIC(15, 2);
ALTER TABLE staff ADD COLUMN legal_name_verification_status BOOLEAN;
ALTER TABLE staff ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE staff ADD COLUMN visa_type VARCHAR(100);
ALTER TABLE staff ADD COLUMN visa_expiry_date DATE;
ALTER TABLE staff ADD COLUMN citizenship_country VARCHAR(100);
ALTER TABLE staff ADD COLUMN native_language VARCHAR(100);
ALTER TABLE staff ADD COLUMN other_languages_spoken VARCHAR(500);
ALTER TABLE staff ADD COLUMN hobbies_and_interests TEXT;
ALTER TABLE staff ADD COLUMN awards_received TEXT;
ALTER TABLE staff ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE staff ADD COLUMN mentoring_status BOOLEAN;
ALTER TABLE staff ADD COLUMN volunteer_activity_hours NUMERIC(5, 1);
ALTER TABLE staff ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE staff ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE staff ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE staff ADD COLUMN github_username VARCHAR(100);
ALTER TABLE staff ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE staff ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE staff ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE staff ADD COLUMN desk_location_coordinate VARCHAR(50);
ALTER TABLE staff ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE staff ADD COLUMN mentor_id INTEGER;
ALTER TABLE staff ADD COLUMN training_completion_status VARCHAR(50)