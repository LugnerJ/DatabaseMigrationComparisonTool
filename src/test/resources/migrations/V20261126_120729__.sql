DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS offices;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
DROP ROLE IF EXISTS senior_dev;
CREATE TABLE offices (
    office_id INT PRIMARY KEY,
    office_name VARCHAR(255) NOT NULL,
    floor_number INT,
    building_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    capacity INT,
    location_city VARCHAR(100),
    head_of_office_name VARCHAR(255)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_id INT REFERENCES offices(office_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    parent_dept_id INT,
    is_operational BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(20)
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    manager_id INT,
    is_remote BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    hours_allocated INT,
    is_billable BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_performance_metrics (
    metric_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    technical_score INT,
    soft_skills_score INT,
    productivity_index DECIMAL(5, 2),
    reviewer_name VARCHAR(255),
    feedback_comments TEXT
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP,
    record_id INT,
    previous_value TEXT,
    new_value TEXT
);
CREATE ROLE analyst_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE senior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON offices TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT ON employee_performance_metrics TO analyst_role;
GRANT SELECT, INSERT ON audit_logs TO analyst_role;
GRANT SELECT, INSERT ON project_assignments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON employees TO senior_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO senior_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO senior_dev;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_allowance INT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN external_identifier UUID;
ALTER TABLE offices ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE offices ADD COLUMN parking_spaces_count INT;
ALTER TABLE offices ADD COLUMN fire_safety_rating INT;
ALTER TABLE offices ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE offices ADD COLUMN cafeteria_available BOOLEAN;
ALTER TABLE offices ADD COLUMN heating_system_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_id INT;
ALTER TABLE project_assignments ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN tech_stack_list TEXT;
ALTER TABLE project_assignments ADD COLUMN deadline_reminder_sent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overhead_cost_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_count INT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE audit_logs ADD COLUMN server_node_id INT;
ALTER TABLE employee_performance_metrics ADD COLUMN career_goal_met BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance_metrics ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE employee_performance_metrics ADD COLUMN mentor_assigned_name VARCHAR(255);
ALTER TABLE employee_performance_metrics ADD COLUMN training_hours_completed INT;
ALTER TABLE employee_performance_metrics ADD COLUMN disciplinary_record_count INT;
INSERT INTO offices (office_id, office_name, capacity) VALUES (1, 'Headquarters', 500);
INSERT INTO departments (dept_id, dept_name, office_id) VALUES (10, 'Engineering', 1);
INSERT INTO employees (emp_id, first_name, last_name, dept_id) VALUES (1001, 'John', 'Doe', 10);
INSERT INTO audit_logs (log_id, event_type) VALUES (1, 'SYSTEM_INIT');
COMMIT;