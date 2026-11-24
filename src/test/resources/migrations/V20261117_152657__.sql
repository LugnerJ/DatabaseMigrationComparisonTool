DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    date_of_birth DATE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    head_of_department INT,
    building_code VARCHAR(10),
    budget NUMERIC(15, 2),
    established_date DATE,
    FOREIGN KEY (head_of_department) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    client_name VARCHAR(200),
    project_lead INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (project_lead) REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(200),
    due_date DATE,
    completed_status BOOLEAN,
    difficulty_rating INT,
    hours_estimated NUMERIC(5, 2),
    notes TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    category VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE task_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT,
    employee_id INT,
    assigned_date DATE,
    role_description VARCHAR(100),
    hours_logged NUMERIC(5, 2),
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    join_date DATE,
    is_admin BOOLEAN,
    contribution_score INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;

GRANT SELECT ON employees TO viewer_user;
GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON tasks TO viewer_user;
GRANT SELECT ON task_assignments TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN evaluation_score INT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT;
ALTER TABLE employees ADD COLUMN sick_leave_days_remaining INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN division_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_email_alias VARCHAR(255);
ALTER TABLE employees ADD COLUMN building_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE employees ADD COLUMN has_health_insurance BOOLEAN;
ALTER TABLE employees ADD COLUMN has_life_insurance BOOLEAN;
ALTER TABLE employees ADD COLUMN has_dental_insurance BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN separation_reason VARCHAR(100)