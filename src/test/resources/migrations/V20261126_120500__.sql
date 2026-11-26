DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS editor_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 1,
    description TEXT,
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    is_manager BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    job_title VARCHAR(100),
    contact_phone VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE work_logs (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    log_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2),
    task_description TEXT,
    location_code VARCHAR(10),
    approved_by_id INT,
    is_billable BOOLEAN DEFAULT TRUE,
    entry_type VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    allocation_percentage INT DEFAULT 100,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON work_logs TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON work_logs TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO editor_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_lead_id INT;
ALTER TABLE projects ADD COLUMN q_a_lead_id INT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN billing_rate_multiplier NUMERIC(3, 2);
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN holiday_pay_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN client_approval_status VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN invoice_reference_number VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN submission_timestamp TIMESTAMP;
ALTER TABLE work_logs ADD COLUMN comments TEXT;
ALTER TABLE work_logs ADD COLUMN internal_reference_id INT;
ALTER TABLE project_assignments ADD COLUMN skill_level_rating INT;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN weekly_meeting_day VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN review_period_start DATE;
ALTER TABLE project_assignments ADD COLUMN review_period_end DATE;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INT;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO projects (title, status) VALUES ('Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (title, status) VALUES ('Database Upgrade', 'PLANNED');
INSERT INTO work_logs (employee_id, project_id, log_date, hours_worked) VALUES (1, 1, CURRENT_DATE, 8.0);
INSERT INTO work_logs (employee_id, project_id, log_date, hours_worked) VALUES (2, 2, CURRENT_DATE, 4.5);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Analyst');