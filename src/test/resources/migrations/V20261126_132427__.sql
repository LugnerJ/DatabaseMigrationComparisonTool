DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    status VARCHAR(20) DEFAULT 'FULL_TIME',
    performance_rating SMALLINT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(10),
    manager_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    project_type VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER,
    difficulty_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Research', 'Building D', 800000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 1, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-01', 2, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (104, 'David', 'Davis', 'david@company.com', '2018-11-10', 3, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (105, 'Eve', 'White', 'eve@company.com', '2022-02-14', 5, 6);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, total_budget) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'HIGH', 101, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, total_budget) VALUES (1002, 'Brand Overhaul', '2023-02-01', '2023-06-30', 'MEDIUM', 103, 50000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, total_budget) VALUES (1003, 'AI Research', '2023-03-01', '2024-03-01', 'CRITICAL', 105, 500000.00);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, difficulty_score) VALUES (1, 1001, 'Setup DB', 101, '2023-02-01', 100, 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, difficulty_score) VALUES (2, 1001, 'API Design', 102, '2023-03-01', 80, 7);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, difficulty_score) VALUES (3, 1002, 'Design Logos', 103, '2023-04-01', 50, 4);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, difficulty_score) VALUES (4, 1003, 'Model Training', 105, '2023-10-01', 20, 10);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage, difficulty_score) VALUES (5, 1001, 'Security Audit', 101, '2023-12-01', 0, 8);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, hours_allocated) VALUES (1, 101, 1001, 'Lead', 400);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, hours_allocated) VALUES (2, 102, 1001, 'Developer', 800);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, hours_allocated) VALUES (3, 103, 1002, 'Designer', 200);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, hours_allocated) VALUES (4, 105, 1003, 'Researcher', 1200);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, hours_allocated) VALUES (5, 101, 1003, 'Consultant', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE employees ADD COLUMN awards TEXT;
ALTER TABLE employees ADD COLUMN health_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN sick_days INTEGER DEFAULT 10;
ALTER TABLE employees ADD COLUMN anniversary_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN alias_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_info TEXT;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN num_dependents INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN pay_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE employees ADD COLUMN reason_for_leaving TEXT;
ALTER TABLE employees ADD COLUMN feedback_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN data_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_sync_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN server_id INTEGER;
ALTER TABLE employees ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN currency_pref VARCHAR(10);
ALTER TABLE employees ADD COLUMN locale VARCHAR(10);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_pref VARCHAR(20);
ALTER TABLE employees ADD COLUMN privacy_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_url TEXT;
ALTER TABLE employees ADD COLUMN twitter_url TEXT;
ALTER TABLE employees ADD COLUMN website_url TEXT;
ALTER TABLE employees ADD COLUMN personal_blog_url TEXT;
ALTER TABLE employees ADD COLUMN membership_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN membership_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN extra_data_field_1 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_2 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_3 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_4 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_5 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_6 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_7 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_8 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_9 TEXT;
ALTER TABLE employees ADD COLUMN extra_data_field_10 TEXT;
ALTER TABLE employees ADD COLUMN internal_log_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN session_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_mfa_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN lock_reason TEXT;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_failed_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_expiry TIMESTAMP;
ALTER TABLE employees ADD COLUMN agreed_to_terms_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN newsletter_subscriber BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN marketing_email_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN data_sharing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN cookies_accepted_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN consent_version VARCHAR(20)