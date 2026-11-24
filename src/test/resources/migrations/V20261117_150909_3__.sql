DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    complexity_score INTEGER,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks VALUES (1001, 500, 101, 'Setup cloud architecture', '2023-06-01', 8, 50);
INSERT INTO task_comments VALUES (9001, 1001, 'Need more resources for networking.', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 500, 101, 'Lead Architect', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN work_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_info TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_ip_address VARCHAR(15);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(15);
ALTER TABLE employees ADD COLUMN home_office_allowance_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage_eligible NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN sabbatical_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor_number INTEGER;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN trade_union_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN mandatory_training_pending BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN assigned_hardware_laptop VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_hardware_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_hardware_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN project_id_primary INTEGER;
ALTER TABLE employees ADD COLUMN project_id_secondary INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_credit_card_limit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN travel_allowance_daily NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN has_security_training BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_data_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer_2 VARCHAR(255)