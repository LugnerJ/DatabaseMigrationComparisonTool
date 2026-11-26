DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    skills TEXT[]
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_primary_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    author_user VARCHAR(100)
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
INSERT INTO departments (name, office_location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000.00, 'Alice');
INSERT INTO departments (name, office_location, budget, manager_name) VALUES ('Marketing', 'Building B', 250000.00, 'Bob');
INSERT INTO departments (name, office_location, budget, manager_name) VALUES ('Human Resources', 'Building C', 150000.00, 'Charlie');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Mike', 'Brown', 'mike.brown@corp.com', 70000.00);
INSERT INTO projects (title, description, status, priority, budget_allocated) VALUES ('Cloud Migration', 'Move servers to cloud', 'In Progress', 1, 100000.00);
INSERT INTO projects (title, description, status, priority, budget_allocated) VALUES ('UI Refresh', 'Update dashboard aesthetics', 'Planned', 2, 50000.00);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 3, 'Designer', 80);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT ON project_logs TO application_user;
GRANT SELECT ON audit_trails TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN system_origin VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_alias VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE project_logs ALTER COLUMN log_entry SET NOT NULL;
ALTER TABLE audit_trails ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_wifi BOOLEAN DEFAULT TRUE;
ALTER TABLE project_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN request_path TEXT;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_secured BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN wiki_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_trails ADD COLUMN browser_info TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_tasks INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_logs ADD COLUMN log_type VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN host_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN climate_controlled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN time_off_taken INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_key_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN cleaning_frequency VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN environment_info VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN application_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN storage_capacity_gb INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN equipment_issued VARCHAR(255);
ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE project_logs ADD COLUMN log_level_code INTEGER;
ALTER TABLE audit_trails ADD COLUMN latency_ms INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN design_file_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN remote_work_ratio NUMERIC(3, 2)