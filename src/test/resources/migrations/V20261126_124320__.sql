DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS project_manager;
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_id INTEGER,
    dept_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary NUMERIC(12, 2),
    contract_type VARCHAR(50),
    security_clearance INTEGER
);
CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(500),
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    department_owner_id INTEGER REFERENCES department_hierarchy(dept_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    role_assigned VARCHAR(100),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    deadline_date TIMESTAMP,
    status_code VARCHAR(20)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    changed_by_user VARCHAR(100),
    change_timestamp TIMESTAMP,
    previous_status VARCHAR(20),
    new_status VARCHAR(20),
    note TEXT
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating_score INTEGER,
    manager_comments TEXT,
    bonus_eligible BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    assignment_start TIMESTAMP,
    assignment_end TIMESTAMP,
    allocation_percentage NUMERIC(5, 2)
);
GRANT SELECT ON department_hierarchy TO audit_user;
GRANT SELECT ON employee_records TO audit_user;
GRANT SELECT ON project_details TO audit_user;
GRANT SELECT ON project_members TO audit_user;
GRANT SELECT ON project_tasks TO audit_user;
GRANT SELECT ON task_history TO audit_user;
GRANT SELECT ON employee_performance TO audit_user;
GRANT SELECT ON project_assignments TO audit_user;
GRANT ALL PRIVILEGES ON project_details TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON project_members TO project_manager;
GRANT ALL PRIVILEGES ON project_assignments TO project_manager;
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN years_of_service INTEGER;
ALTER TABLE employee_records ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE project_details ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE project_details ADD COLUMN manager_id INTEGER;
ALTER TABLE project_details ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_details ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE department_hierarchy ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE department_hierarchy ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN administrative_head_name VARCHAR(255);
ALTER TABLE department_hierarchy ADD COLUMN office_building_address TEXT;
ALTER TABLE department_hierarchy ADD COLUMN emergency_evacuation_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN training_needs TEXT;
ALTER TABLE employee_performance ADD COLUMN growth_potential_index INTEGER;
ALTER TABLE employee_performance ADD COLUMN disciplinary_record_exists BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN promotion_recommendation BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE task_history ADD COLUMN update_severity_level VARCHAR(20);
ALTER TABLE task_history ADD COLUMN system_log_origin VARCHAR(100);
ALTER TABLE task_history ADD COLUMN affected_module_id VARCHAR(50);
ALTER TABLE task_history ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_history ADD COLUMN retry_count INTEGER;