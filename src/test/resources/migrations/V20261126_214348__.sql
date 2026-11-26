DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_code VARCHAR(20) UNIQUE NOT NULL,
    city_name VARCHAR(100),
    country_region VARCHAR(100),
    postal_code VARCHAR(20),
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    dept_code CHAR(5),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    employment_type VARCHAR(50)
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER,
    priority_level VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(255),
    is_billable BOOLEAN,
    internal_ref_code VARCHAR(50)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    status_code VARCHAR(20),
    assigned_date DATE,
    due_date DATE,
    hours_spent INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_assigned VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE,
    is_primary_lead BOOLEAN,
    allocation_percentage INTEGER
);

INSERT INTO office_locations (office_code, city_name, country_region, postal_code) VALUES ('NYC-01', 'New York', 'USA', '10001');
INSERT INTO office_locations (office_code, city_name, country_region, postal_code) VALUES ('LON-02', 'London', 'UK', 'EC1A');
INSERT INTO departments (dept_name, office_id, manager_name, budget_allocation, dept_code) VALUES ('Engineering', 1, 'Alice Smith', 500000.00, 'ENG01');
INSERT INTO departments (dept_name, office_id, manager_name, budget_allocation, dept_code) VALUES ('Marketing', 2, 'Bob Jones', 250000.00, 'MKT02');
INSERT INTO employees (first_name, last_name, email_address, hire_date, salary_level, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 5, 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email_address, hire_date, salary_level, dept_id, job_title) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', '2021-03-15', 4, 2, 'Manager');

GRANT SELECT, INSERT, UPDATE ON office_locations TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON departments TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON employees TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN lead_architect VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN storage_bucket_url TEXT;
ALTER TABLE project_metadata ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE office_locations ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE office_locations ADD COLUMN reception_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN hq_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_assignment VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN qa_manager VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN client_sla_level VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE employee_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_requirements_met BOOLEAN;
ALTER TABLE office_locations ADD COLUMN emergency_assembly_point VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN local_time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN payroll_cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN intercompany_billing_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_screening_status VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN block_reason_code VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN rotation_cycle_id INTEGER;