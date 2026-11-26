DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    department_code CHAR(5)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    employment_status VARCHAR(50),
    emergency_contact VARCHAR(100),
    phone_number VARCHAR(20),
    date_of_birth DATE,
    years_of_experience INTEGER
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    performance_score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT,
    bonus_amount NUMERIC(10, 2),
    goal_achievement_percentage NUMERIC(5, 2),
    training_required BOOLEAN DEFAULT FALSE,
    promotion_eligibility BOOLEAN DEFAULT FALSE,
    project_contribution_rating INTEGER,
    teamwork_rating INTEGER,
    leadership_rating INTEGER
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    stakeholder_name VARCHAR(255),
    project_phase VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    status VARCHAR(50),
    task_description TEXT,
    complexity_index INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage NUMERIC(5, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(100),
    user_involved VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level VARCHAR(20),
    details TEXT,
    affected_rows INTEGER
);
CREATE TABLE company_resources (
    resource_id INTEGER PRIMARY KEY,
    resource_name VARCHAR(255),
    resource_type VARCHAR(100),
    purchase_date DATE,
    maintenance_interval_days INTEGER,
    last_maintenance_date DATE,
    current_status VARCHAR(50),
    assigned_department INTEGER REFERENCES departments(department_id),
    serial_number VARCHAR(100),
    warranty_expiry_date DATE,
    cost_to_replace NUMERIC(15, 2)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON company_resources TO data_analyst;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN permanent_address TEXT;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_system_account VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_threshold INTEGER;
ALTER TABLE company_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE company_resources ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE company_resources ADD COLUMN usage_category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN process_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN system_module VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN escalation_contact VARCHAR(255);