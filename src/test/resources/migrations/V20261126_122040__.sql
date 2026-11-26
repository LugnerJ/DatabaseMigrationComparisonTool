DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE employee_departments (
    emp_dept_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    task_description TEXT,
    priority_level INT,
    assigned_to INT REFERENCES employees(employee_id),
    deadline DATE,
    status_code VARCHAR(20)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_departments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'LAX-02');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'Human Resources', 150000.00, 'CHI-03');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (4, 'Sales', 300000.00, 'SEA-04');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (5, 'Operations', 400000.00, 'HOU-05');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 72000, 'Marketing Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2019-06-10', 68000, 'HR Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (104, 'Diana', 'Prince', 'diana.prince@corp.com', '2022-09-01', 95000, 'Sales Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (105, 'Edward', 'Norton', 'ed.norton@corp.com', '2023-01-05', 78000, 'Operations Lead');

INSERT INTO employee_departments (emp_dept_id, employee_id, department_id, role_description) VALUES (1, 101, 1, 'Development Oversight');
INSERT INTO employee_departments (emp_dept_id, employee_id, department_id, role_description) VALUES (2, 102, 2, 'Content Strategy');
INSERT INTO employee_departments (emp_dept_id, employee_id, department_id, role_description) VALUES (3, 103, 3, 'Recruitment');
INSERT INTO employee_departments (emp_dept_id, employee_id, department_id, role_description) VALUES (4, 104, 4, 'Client Acquisition');
INSERT INTO employee_departments (emp_dept_id, employee_id, department_id, role_description) VALUES (5, 105, 5, 'Workflow Optimization');

INSERT INTO project_tasks (task_id, project_name, task_description, priority_level, assigned_to, deadline, status_code) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', 1, 101, '2024-12-31', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_name, task_description, priority_level, assigned_to, deadline, status_code) VALUES (2, 'Brand Refresh', 'Update visual identity across platforms', 2, 102, '2024-11-15', 'PENDING');
INSERT INTO project_tasks (task_id, project_name, task_description, priority_level, assigned_to, deadline, status_code) VALUES (3, 'Policy Revision', 'Update internal employee handbook', 3, 103, '2024-10-30', 'NOT_STARTED');
INSERT INTO project_tasks (task_id, project_name, task_description, priority_level, assigned_to, deadline, status_code) VALUES (4, 'Q4 Expansion', 'Secure partnerships in new market', 1, 104, '2024-12-15', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_name, task_description, priority_level, assigned_to, deadline, status_code) VALUES (5, 'Facility Upgrade', 'Renovate central office space', 2, 105, '2025-01-15', 'NOT_STARTED');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN budget_allocation NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN room_capacity INT;
ALTER TABLE project_tasks ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN qa_tested BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_compliance_date DATE;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_feedback_rating INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INT;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INT;
ALTER TABLE project_tasks ADD COLUMN data_storage_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bandwidth_usage_mb INT;
ALTER TABLE project_tasks ADD COLUMN latency_sla_ms INT;
ALTER TABLE project_tasks ADD COLUMN downtime_tolerance_percentage DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN release_date DATE;
ALTER TABLE project_tasks ADD COLUMN deprecated_feature_list TEXT;
ALTER TABLE project_tasks ADD COLUMN migration_script_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN security_scan_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN incident_response_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN backup_frequency_hours INT;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_site VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN service_level_objective VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_interest_rate DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN architecture_diagram_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN business_value_score INT;
ALTER TABLE project_tasks ADD COLUMN priority_override_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sunset_date DATE;
ALTER TABLE project_tasks ADD COLUMN vendor_contact_info VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN warranty_expiration_date DATE;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_hours VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN access_control_list_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cross_functional_team_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements_spec VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN software_dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN developer_documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN user_manual_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN localization_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN accessibility_compliance_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN patent_filing_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN training_material_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_collection_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN usage_analytics_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retention_policy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN business_continuity_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environmental_impact_score INT;
ALTER TABLE project_tasks ADD COLUMN green_initiatives_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN social_responsibility_alignment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ethics_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN final_approval_signature VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN storage_tier_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cache_strategy_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cdn_configuration_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rate_limiting_threshold_requests INT;
ALTER TABLE project_tasks ADD COLUMN load_balancer_config_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN ssl_certificate_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN domain_name_record VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN internal_ip_range VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_endpoint_uri VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN authentication_protocol VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN encryption_algorithm_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN keyspace_rotation_frequency_days INT;
ALTER TABLE project_tasks ADD COLUMN audit_group_id VARCHAR(50)