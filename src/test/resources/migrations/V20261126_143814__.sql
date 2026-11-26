DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    description TEXT,
    created_by VARCHAR(50),
    modified_by VARCHAR(50),
    severity_rank INTEGER,
    phase_name VARCHAR(50),
    dependency_task_id INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Chicago', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'San Francisco', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00, '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, '2019-11-10');

INSERT INTO projects (project_id, project_name, start_date, manager_id, budget_allocated) VALUES (1001, 'Cloud Migration', '2023-05-01', 101, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, manager_id, budget_allocated) VALUES (1002, 'Web Portal', '2023-06-15', 102, 75000.00);

INSERT INTO project_members (assignment_id, project_id, emp_id, role, joined_date) VALUES (1, 1001, 101, 'Lead', '2023-05-01');
INSERT INTO project_members (assignment_id, project_id, emp_id, role, joined_date) VALUES (2, 1001, 102, 'Developer', '2023-05-10');
INSERT INTO project_members (assignment_id, project_id, emp_id, role, joined_date) VALUES (3, 1002, 103, 'Designer', '2023-06-20');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (5001, 1001, 'Setup AWS', 101, '2023-06-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (5002, 1001, 'Write Lambda', 102, '2023-06-10', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (5003, 1002, 'Design UX', 103, '2023-07-01', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN keyboard_layout VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_ide VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN chair_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN entry_floor INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN system_role VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secret_question_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN email_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN auto_approve_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN weekly_work_hours INTEGER;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN honors_and_awards TEXT;
ALTER TABLE employees ADD COLUMN publication_links TEXT;
ALTER TABLE employees ADD COLUMN patent_count INTEGER;
ALTER TABLE employees ADD COLUMN patent_ids TEXT;
ALTER TABLE employees ADD COLUMN primary_programming_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_programming_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN database_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN operating_system VARCHAR(50);
ALTER TABLE employees ADD COLUMN cloud_provider_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN devops_tool_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN testing_framework_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN agile_methodology_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN design_software_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN documentation_tool_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employees ADD COLUMN public_speaking_count INTEGER;
ALTER TABLE employees ADD COLUMN mentor_assigned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentee_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_wiki_contributions INTEGER;
ALTER TABLE employees ADD COLUMN research_papers_count INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours_annual INTEGER;
ALTER TABLE employees ADD COLUMN hobby_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN pet_count INTEGER;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20)