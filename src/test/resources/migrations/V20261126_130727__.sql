DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_records;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_records;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_records (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_head VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    floor_number INTEGER
);
CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES department_records(dept_id),
    is_remote BOOLEAN,
    emergency_contact VARCHAR(255),
    notes TEXT
);
CREATE TABLE project_records (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    dept_id INTEGER REFERENCES department_records(dept_id),
    client_name VARCHAR(255),
    proj_description TEXT
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_records(emp_id),
    due_date TIMESTAMP,
    completion_status VARCHAR(50),
    priority_label VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    feedback TEXT,
    review_score INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES project_records(proj_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    is_lead BOOLEAN,
    security_clearance INTEGER,
    comments TEXT,
    approval_status VARCHAR(50)
);
ALTER TABLE department_records ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE department_records ADD COLUMN sector VARCHAR(50);
ALTER TABLE department_records ADD COLUMN division_code VARCHAR(20);
ALTER TABLE department_records ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE department_records ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN termination_date DATE;
ALTER TABLE employee_records ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_records ADD COLUMN skill_set TEXT;
ALTER TABLE project_records ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_records ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_records ADD COLUMN risk_assessment VARCHAR(255);
ALTER TABLE project_records ADD COLUMN milestone_date DATE;
ALTER TABLE project_records ADD COLUMN last_audit_date DATE;
GRANT SELECT, INSERT, UPDATE ON department_records TO service_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_records TO service_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_user;
INSERT INTO department_records (dept_id, dept_name, dept_head, budget_allocation, office_location, floor_number, regional_code, sector, division_code, business_unit, tax_id) VALUES (1, 'Engineering', 'John Doe', 500000.00, 'Building A', 2, 'REG01', 'Tech', 'DIV-A', 'Unit-1', 'TAX-001');
INSERT INTO department_records (dept_id, dept_name, dept_head, budget_allocation, office_location, floor_number, regional_code, sector, division_code, business_unit, tax_id) VALUES (2, 'Operations', 'Jane Smith', 300000.00, 'Building B', 1, 'REG02', 'Admin', 'DIV-B', 'Unit-2', 'TAX-002');
INSERT INTO employee_records (emp_id, first_name, last_name, email, hire_date, salary_grade, dept_id, is_remote, phone_number, job_title, skill_set) VALUES (101, 'Alice', 'Brown', 'alice@company.com', '2022-01-15', 5, 1, FALSE, '555-0101', 'Senior Dev', 'SQL, Python');
INSERT INTO employee_records (emp_id, first_name, last_name, email, hire_date, salary_grade, dept_id, is_remote, phone_number, job_title, skill_set) VALUES (102, 'Bob', 'White', 'bob@company.com', '2022-03-20', 4, 2, TRUE, '555-0102', 'Analyst', 'Excel, SQL');
INSERT INTO project_records (proj_id, proj_name, start_date, end_date, status, budget, priority_level, dept_id, currency_type, internal_code) VALUES (501, 'Migration Project', '2023-01-01', '2023-12-31', 'Active', 100000.00, 1, 1, 'USD', 'PROJ-501');
INSERT INTO employee_tasks (task_id, task_name, assigned_to, due_date, completion_status, priority_label, estimated_hours) VALUES (1001, 'Setup DB', 101, '2023-02-01 09:00:00', 'In Progress', 'High', 20);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, allocation_percentage, is_lead) VALUES (9001, 501, 101, 'Lead Developer', 100, TRUE);
ALTER TABLE department_records ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE department_records ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE department_records ADD COLUMN timezone VARCHAR(50);
ALTER TABLE department_records ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE department_records ADD COLUMN capability_score INTEGER;
ALTER TABLE employee_records ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN birth_date DATE;
ALTER TABLE employee_records ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN tax_region VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_records ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_records ADD COLUMN dependency_list TEXT;
ALTER TABLE project_records ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_records ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE project_records ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE employee_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN verify_date TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_identifier VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_multiplier FLOAT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE department_records ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE department_records ADD COLUMN physical_access_level INTEGER;
ALTER TABLE department_records ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE department_records ADD COLUMN capacity_max INTEGER;
ALTER TABLE department_records ADD COLUMN climate_control_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_records ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_records ADD COLUMN secondary_technology_stack TEXT;
ALTER TABLE project_records ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE project_records ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_records ADD COLUMN repository_link VARCHAR(512);
ALTER TABLE employee_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE employee_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN velocity_contribution INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_requirement BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(10, 2);
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM service_user;
GRANT SELECT, INSERT, UPDATE ON department_records, employee_records, project_records, employee_tasks, project_assignments TO service_user;