DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    status VARCHAR(20),
    is_remote BOOLEAN,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    deadline DATE,
    status VARCHAR(20),
    priority INTEGER,
    total_estimated_hours INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    priority_level VARCHAR(10),
    estimated_effort INTEGER,
    actual_effort INTEGER,
    notes TEXT,
    reviewer_id INTEGER,
    task_type VARCHAR(50),
    last_updated TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(50),
    modified_by VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget, manager_name) VALUES (1, 'Engineering', 'Building A', 5000000, 'Alice Smith');
INSERT INTO departments (dept_id, dept_name, office_location, budget, manager_name) VALUES (2, 'HR', 'Building B', 1000000, 'Bob Johnson');
INSERT INTO departments (dept_id, dept_name, office_location, budget, manager_name) VALUES (3, 'Marketing', 'Building C', 2500000, 'Charlie Brown');
INSERT INTO departments (dept_id, dept_name, office_location, budget, manager_name) VALUES (4, 'Sales', 'Building D', 3000000, 'Diana Prince');
INSERT INTO departments (dept_id, dept_name, office_location, budget, manager_name) VALUES (5, 'Finance', 'Building A', 4000000, 'Edward Norton');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Developer', 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1, 'Lead Dev', 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status) VALUES (103, 'Mike', 'Jones', 'mike.jones@corp.com', '2021-03-10', 60000, 2, 'Recruiter', 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status) VALUES (104, 'Sara', 'Connor', 'sara.connor@corp.com', '2022-07-01', 75000, 3, 'Analyst', 'Full-time');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, status) VALUES (105, 'Tom', 'Hardy', 'tom.hardy@corp.com', '2023-02-14', 95000, 4, 'Manager', 'Full-time');

INSERT INTO projects (project_id, project_name, start_date, deadline, status, priority, total_estimated_hours, assigned_dept_id) VALUES (1, 'Alpha Upgrade', '2024-01-01', '2024-12-31', 'In-Progress', 1, 1000, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, status, priority, total_estimated_hours, assigned_dept_id) VALUES (2, 'Beta Launch', '2024-03-01', '2024-09-01', 'Planning', 2, 500, 3);
INSERT INTO projects (project_id, project_name, start_date, deadline, status, priority, total_estimated_hours, assigned_dept_id) VALUES (3, 'Gamma Migration', '2024-06-01', '2025-06-01', 'New', 3, 2000, 1);

INSERT INTO employee_tasks (task_id, emp_id, project_id, task_description, assigned_date, due_date, completed, priority_level, estimated_effort, actual_effort) VALUES (501, 101, 1, 'Database Refactoring', '2024-01-10', '2024-02-10', FALSE, 'High', 40, 0);
INSERT INTO employee_tasks (task_id, emp_id, project_id, task_description, assigned_date, due_date, completed, priority_level, estimated_effort, actual_effort) VALUES (502, 102, 1, 'UI Component Design', '2024-01-15', '2024-03-15', FALSE, 'Medium', 80, 0);
INSERT INTO employee_tasks (task_id, emp_id, project_id, task_description, assigned_date, due_date, completed, priority_level, estimated_effort, actual_effort) VALUES (503, 104, 2, 'Market Research', '2024-03-05', '2024-04-05', FALSE, 'Low', 20, 0);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, start_date, end_date, allocation_percentage, is_lead) VALUES (1001, 101, 1, 'Engineer', '2024-01-01', '2024-12-31', 100, FALSE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, start_date, end_date, allocation_percentage, is_lead) VALUES (1002, 102, 1, 'Team Lead', '2024-01-01', '2024-12-31', 50, TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role, start_date, end_date, allocation_percentage, is_lead) VALUES (1003, 104, 2, 'Analyst', '2024-03-01', '2024-09-01', 100, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_used INTEGER;
ALTER TABLE employees ADD COLUMN total_training_budget NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN current_training_spend NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN assigned_parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_key_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN key_card_expiry DATE;
ALTER TABLE employees ADD COLUMN physical_access_permissions TEXT;
ALTER TABLE employees ADD COLUMN digital_access_permissions TEXT;
ALTER TABLE employees ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN external_display_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN enterprise_license_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN project_management_tool_role VARCHAR(50);
ALTER TABLE employees ADD COLUMN repository_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN mailing_list_subscriptions TEXT;
ALTER TABLE employees ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN pbx_extension_number INTEGER;
ALTER TABLE employees ADD COLUMN voip_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN conferencing_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_security_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN mandatory_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_declaration_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN ip_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN nda_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN drug_test_result VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN relocation_package_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(100);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN severance_package_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN references_checked BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_verification_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN job_description_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN recruiter_id INTEGER;
ALTER TABLE employees ADD COLUMN onboarding_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN office_key_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE employees ADD COLUMN gym_access_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN bus_pass_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_stipend_received BOOLEAN;
ALTER TABLE employees ADD COLUMN internet_service_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_setup_verified BOOLEAN;
ALTER TABLE employees ADD COLUMN last_performance_feedback_date DATE;
ALTER TABLE employees ADD COLUMN project_lead_count INTEGER;
ALTER TABLE employees ADD COLUMN peer_recognition_score INTEGER;
ALTER TABLE employees ADD COLUMN internal_project_participation_count INTEGER;
ALTER TABLE employees ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employees ADD COLUMN published_articles_count INTEGER;
ALTER TABLE employees ADD COLUMN patent_applications_count INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours_recorded INTEGER;
ALTER TABLE employees ADD COLUMN donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_committee_member BOOLEAN;
ALTER TABLE employees ADD COLUMN gender_pronouns VARCHAR(20)