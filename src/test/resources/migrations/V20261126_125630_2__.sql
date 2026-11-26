DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_priority_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS internal_users;
DROP USER IF EXISTS data_analyst_role;
DROP USER IF EXISTS system_admin_user;

CREATE TABLE employee_records (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score DECIMAL(5, 2)
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget_allocation DECIMAL(15, 2),
    location_code VARCHAR(50)
);

CREATE TABLE department_staff (
    assignment_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES company_departments(department_id),
    employee_id INT REFERENCES employee_records(employee_id),
    role_description TEXT,
    assignment_start DATE
);

CREATE TABLE company_projects (
    project_id INT PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    manager_id INT REFERENCES employee_records(employee_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    employee_id INT REFERENCES employee_records(employee_id),
    access_level VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    status_code VARCHAR(20)
);

CREATE TABLE task_priority_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    old_priority INT,
    new_priority INT,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100)
);

CREATE TABLE employee_tasks (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employee_records(employee_id),
    hours_worked DECIMAL(10, 2)
);

CREATE TABLE project_assignments (
    project_assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    department_id INT REFERENCES company_departments(department_id),
    notes TEXT
);

CREATE TABLE internal_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    access_token VARCHAR(255),
    last_login TIMESTAMP,
    user_type VARCHAR(20)
);

CREATE USER system_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO system_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_role;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN years_of_experience INT;
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN disciplinary_strikes INT;
ALTER TABLE employee_records ADD COLUMN current_project_id INT;

ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN parent_department_id INT;
ALTER TABLE company_departments ADD COLUMN project_lead_id INT;
ALTER TABLE company_departments ADD COLUMN total_desk_count INT;
ALTER TABLE company_departments ADD COLUMN emergency_evacuation_point VARCHAR(50);

ALTER TABLE company_projects ADD COLUMN priority_level INT;
ALTER TABLE company_projects ADD COLUMN security_clearance_required INT;
ALTER TABLE company_projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE company_projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN progress_percentage INT;
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE company_projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN sponsor_department_id INT;
ALTER TABLE company_projects ADD COLUMN tech_stack_notes TEXT;
ALTER TABLE company_projects ADD COLUMN deployment_region VARCHAR(50);

ALTER TABLE internal_users ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE internal_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE internal_users ADD COLUMN session_timeout_minutes INT;
ALTER TABLE internal_users ADD COLUMN login_attempts_count INT;
ALTER TABLE internal_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE internal_users ADD COLUMN account_locked BOOLEAN;
ALTER TABLE internal_users ADD COLUMN force_password_change BOOLEAN;
ALTER TABLE internal_users ADD COLUMN associated_employee_id INT;
ALTER TABLE internal_users ADD COLUMN security_question_hash TEXT;
ALTER TABLE internal_users ADD COLUMN primary_device_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN task_complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN estimation_accuracy_score INT;
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP;