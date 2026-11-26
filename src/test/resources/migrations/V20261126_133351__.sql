DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_budget_history;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active',
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    linkedin_url VARCHAR(255),
    emergency_contact VARCHAR(255),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budget_history (
    history_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    amount_allocated NUMERIC(15, 2),
    fiscal_year INTEGER,
    audit_log TEXT
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    role VARCHAR(100)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budget_history TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON department_budget_history TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, location, budget_limit) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('HR', 'London', 1000000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Sales', 'Tokyo', 2500000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, is_manager) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, is_manager) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2, 72000, FALSE);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, is_manager) 
VALUES ('Bob', 'Johnson', 'bob.j@corp.com', '2019-11-10', 1, 85000, FALSE);

INSERT INTO employee_profiles (employee_id, bio, linkedin_url) VALUES (1, 'Lead Engineer', 'linkedin.com/in/johndoe');
INSERT INTO employee_profiles (employee_id, bio, linkedin_url) VALUES (2, 'HR Specialist', 'linkedin.com/in/janesmith');

INSERT INTO employee_tasks (employee_id, title, priority, due_date) VALUES (1, 'Database migration', 1, '2024-12-31');
INSERT INTO employee_tasks (employee_id, title, priority, due_date) VALUES (3, 'Refactor API', 2, '2024-12-25');

INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_id) VALUES (1, '2023-12-01', 5, 'Excellent leadership', 1);
INSERT INTO employee_performance (employee_id, review_date, score, comments, reviewer_id) VALUES (3, '2023-12-01', 4, 'Great technical skills', 1);

INSERT INTO project_assignments (employee_id, project_name, start_date, role) VALUES (1, 'Apollo', '2024-01-01', 'Lead');
INSERT INTO project_assignments (employee_id, project_name, start_date, role) VALUES (3, 'Apollo', '2024-01-01', 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_service INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN corporate_credit_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN signature_image_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN bio_summary TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_proficiency_score INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN hardware_assignment VARCHAR(255);
ALTER TABLE employees ADD COLUMN software_license_access VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_badge_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contractor_end_date DATE;
ALTER TABLE employees ADD COLUMN onboarding_status VARCHAR(50);