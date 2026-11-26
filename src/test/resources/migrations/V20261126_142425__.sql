DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_code VARCHAR(10),
    internal_ref_id INTEGER,
    dept_tier INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    position_title VARCHAR(100),
    is_contractor BOOLEAN,
    clearance_level INTEGER,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    reports_to INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    tag_category VARCHAR(50),
    is_milestone BOOLEAN,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20),
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    billing_rate INTEGER,
    role_description VARCHAR(200),
    approval_status VARCHAR(50),
    compliance_check_passed BOOLEAN,
    audit_log_id INTEGER,
    comments TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 'Alice Smith', 'ENG-01', 100, 1);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE, 'Bob Jones', 'SAL-01', 101, 2);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000, '2023-01-15', 'Lead Dev', FALSE, 5, '555-0101', 'Jane Doe', NULL);
INSERT INTO employees VALUES (102, 'Sara', 'Smith', 'ssmith@corp.com', 1, 85000, '2023-02-20', 'Backend Dev', FALSE, 4, '555-0102', 'Mike Smith', 101);
INSERT INTO tasks VALUES (1, 'Setup DB', 101, 1, '2023-12-31 23:59:59', 'In Progress', 40, 10, 5, 'Infrastructure', TRUE, 'Base setup of DB');
INSERT INTO tasks VALUES (2, 'Write Docs', 102, 2, '2023-12-31 23:59:59', 'Pending', 20, 0, 3, 'Documentation', FALSE, 'Write user manual');
INSERT INTO project_assignments VALUES (1, 'PRJ-2023-X', 101, '2023-01-01', '2023-12-31', 150, 'System Architect', 'Approved', TRUE, 999, 'Initial project launch');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_bracket_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_cert_count INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(50);
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN commuting_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill_set VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill_set VARCHAR(100);
ALTER TABLE employees ADD COLUMN academic_degree VARCHAR(50);
ALTER TABLE employees ADD COLUMN thesis_topic VARCHAR(200);
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE departments ADD COLUMN kitchen_access BOOLEAN;
ALTER TABLE departments ADD COLUMN quiet_zone_availability BOOLEAN;
ALTER TABLE departments ADD COLUMN window_view_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN seating_capacity INTEGER;
ALTER TABLE departments ADD COLUMN fire_extinguisher_loc VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_route VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE departments ADD COLUMN vlan_id INTEGER;
ALTER TABLE tasks ADD COLUMN bug_severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_repeatable BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN rollback_procedure_exists BOOLEAN;
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN code_review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN qa_engineer_assigned_id INTEGER;
ALTER TABLE tasks ADD COLUMN customer_impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cloud_resource_usage_estimate INTEGER;
ALTER TABLE project_assignments ADD COLUMN data_sovereignty_region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN gdpr_compliant BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN export_control_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN pii_data_handling_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN service_level_agreement_target INTEGER;
ALTER TABLE project_assignments ADD COLUMN contingency_fund_amount INTEGER;
ALTER TABLE project_assignments ADD COLUMN stakeholder_contact_list_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN technical_debt_interest_rate_percent NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN agile_sprint_cycle_weeks INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN wiki_page_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN backlog_priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN release_version_tag VARCHAR(20)