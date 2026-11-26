DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    position_title VARCHAR(100),
    is_full_time BOOLEAN,
    performance_rating INTEGER,
    emergency_contact VARCHAR(255),
    notes TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    budget_allocated INTEGER,
    lead_id INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    hours_per_week INTEGER,
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Lead Arch');
INSERT INTO projects (title, start_date, end_date, priority_level, description, budget_allocated) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Migrating on-prem servers to cloud', 100000);
INSERT INTO projects (title, start_date, end_date, priority_level, description, budget_allocated) VALUES ('New UI Design', '2023-06-01', '2023-09-01', 2, 'Refining user interface', 50000);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_per_week, assigned_date) VALUES (1, 1, 'Developer', 40, '2023-01-05');
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_per_week, assigned_date) VALUES (2, 1, 'Lead', 20, '2023-01-05');
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT ALL PRIVILEGES ON departments TO project_manager;
GRANT ALL PRIVILEGES ON employees TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_assignments TO project_manager;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN Github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_secondary VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repo_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN staging_server_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN production_server_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_protocol VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN audit_performed_by VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_billable_unit BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN hq_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN regulatory_authority VARCHAR(255);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(255);
ALTER TABLE departments ADD COLUMN policy_doc_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_audit_frequency_days INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN time_tracking_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billable_hours_monthly INTEGER;
ALTER TABLE project_assignments ADD COLUMN non_billable_hours_monthly INTEGER;
ALTER TABLE project_assignments ADD COLUMN overhead_percentage NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN performance_metric_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_required TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_verified BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_list_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN feedback_from_manager TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_from_home_approved BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_budget_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN archival_status VARCHAR(20)