DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(100)
);
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'New York');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 100000.00, 'San Francisco');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 250000.00, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 2, 70000.00);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Cloud Migration', '2024-01-01', '2024-06-30', 'in-progress', 3);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Security Audit', '2024-02-01', '2024-03-01', 'planned', 5);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Employee Portal', '2024-04-01', '2024-12-31', 'planned', 2);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 3, 'HR Consultant');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN industry VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN office_desk VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN ticket_system_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_shift VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_attended BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN standup_notes TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_plan_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_key_card_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN purchase_order_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN device_id_assigned VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_bank_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN secretary_id INTEGER;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN kpi_goal_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_profile_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE departments ADD COLUMN environmental_compliance BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_permissions BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_medical_notes TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN incident_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_approval BOOLEAN;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hardware_approved BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN software_approved BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN renovation_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN build_server_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN clearance_verified_by INTEGER;
ALTER TABLE employees ADD COLUMN training_cert_expiry_date DATE;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_vlan_id INTEGER;
ALTER TABLE departments ADD COLUMN subnet_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN feature_flag_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN experiment_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN direct_report_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_supplies_budget NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN electricity_meter_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN api_gateway_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN load_balancer_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_coverage_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN emergency_contact_override VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_vpn_required BOOLEAN;
ALTER TABLE employees ADD COLUMN security_key_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN air_quality_sensor_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_alarm_zone INTEGER;
ALTER TABLE projects ADD COLUMN database_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_override_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN compliance_check_passed BOOLEAN