DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    budget_allocation INTEGER,
    priority_level SMALLINT,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    role_assigned VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id),
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_emp FOREIGN KEY (employee_id) REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to INTEGER,
    CONSTRAINT fk_task_proj FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_task_emp FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE ROLE analyst_role;
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT analyst_role TO read_only_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_certification VARCHAR(255);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN hardware_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_access_list TEXT;
ALTER TABLE employees ADD COLUMN project_tags TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_history TEXT;
ALTER TABLE employees ADD COLUMN previous_salary INTEGER;
ALTER TABLE employees ADD COLUMN salary_history TEXT;
ALTER TABLE employees ADD COLUMN benefit_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE employees ADD COLUMN expiry_date DATE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN peer_contact_list TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN campus_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN region_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_visibility BOOLEAN;
ALTER TABLE employees ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN default_app_theme VARCHAR(50);
ALTER TABLE employees ADD COLUMN email_signature TEXT;
ALTER TABLE employees ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN pager_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN intercom_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN wifi_mac_address VARCHAR(50);
ALTER TABLE employees ADD COLUMN ip_address_assignment VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_profile_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN account_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN password_expiry_date DATE;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN security_question_id INTEGER;
ALTER TABLE employees ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_role_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_role_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN organizational_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN project_code_default VARCHAR(20);
ALTER TABLE employees ADD COLUMN expense_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_authorization_level INTEGER;
ALTER TABLE employees ADD COLUMN signature_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255)