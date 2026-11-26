DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_staff (
    staff_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    dept_id INT REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_date DATE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    total_budget NUMERIC(15, 2),
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    completed BOOLEAN DEFAULT FALSE,
    deadline DATE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_date DATE,
    hours_allocated INT,
    notes TEXT
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_staff TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'Johnson', 'alice.johnson@corp.com', '2019-11-20', 95000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO department_staff (staff_id, employee_id, dept_id, role_title, is_lead, assigned_date) VALUES (1, 1, 1, 'Software Engineer', FALSE, '2020-01-01');
INSERT INTO department_staff (staff_id, employee_id, dept_id, role_title, is_lead, assigned_date) VALUES (2, 2, 2, 'Marketing Manager', TRUE, '2021-03-15');
INSERT INTO department_staff (staff_id, employee_id, dept_id, role_title, is_lead, assigned_date) VALUES (3, 3, 1, 'Senior Architect', TRUE, '2019-11-20');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, total_budget, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 100000.00, 'Migrate on-prem servers to AWS');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, total_budget, description) VALUES (2, 'Brand Refresh', '2023-02-01', '2023-06-30', 'Active', 2, 50000.00, 'Update company identity');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, completed, deadline) VALUES (1, 1, 'Audit Inventory', 40, 35, TRUE, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, completed, deadline) VALUES (2, 1, 'Data Backup', 120, 0, FALSE, '2023-04-01');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, completed, deadline) VALUES (3, 2, 'Logo Design', 80, 80, TRUE, '2023-03-01');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, assignment_date, hours_allocated, notes) VALUES (1, 1, 1, '2023-01-05', 40, 'Completed on time');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, assignment_date, hours_allocated, notes) VALUES (2, 2, 3, '2023-02-01', 120, 'Requires supervisor review');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, assignment_date, hours_allocated, notes) VALUES (3, 3, 2, '2023-02-10', 80, 'Approved by design lead');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_debt_score INT;
ALTER TABLE projects ADD COLUMN automation_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN performance_metric_target NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN vendor_dependency_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INT;
ALTER TABLE projects ADD COLUMN innovation_index INT;
ALTER TABLE projects ADD COLUMN business_value_score INT;
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;
ALTER TABLE projects ADD COLUMN support_end_date DATE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN devops_pipeline_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_frequency_days INT;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_path TEXT;
ALTER TABLE projects ADD COLUMN service_level_agreement_target VARCHAR(100);
ALTER TABLE projects ADD COLUMN operational_cost_monthly NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE projects ADD COLUMN gdrp_relevant BOOLEAN;
ALTER TABLE projects ADD COLUMN data_sovereignty_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_at_rest_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN staging_environment_available BOOLEAN;
ALTER TABLE projects ADD COLUMN qa_automation_coverage_percent INT;
ALTER TABLE projects ADD COLUMN production_ready_status BOOLEAN;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE projects ADD COLUMN rollback_plan_exists BOOLEAN;
ALTER TABLE projects ADD COLUMN training_required BOOLEAN;
ALTER TABLE projects ADD COLUMN knowledge_base_article_id INT;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN usage_analytics_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN feedback_loop_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN legacy_support_years INT;
ALTER TABLE projects ADD COLUMN team_capacity_factor NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN peak_load_projection_users INT;
ALTER TABLE projects ADD COLUMN data_growth_per_month_gb NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN cache_strategy_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN api_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN authorization_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN monitoring_alerts_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN incident_response_protocol VARCHAR(100);
ALTER TABLE projects ADD COLUMN patch_management_cadence VARCHAR(50);
ALTER TABLE projects ADD COLUMN hardware_requirements_description TEXT;
ALTER TABLE projects ADD COLUMN network_bandwidth_requirement_mbps INT;
ALTER TABLE projects ADD COLUMN latency_tolerance_ms INT;
ALTER TABLE projects ADD COLUMN concurrency_limit INT;
ALTER TABLE projects ADD COLUMN request_timeout_ms INT;
ALTER TABLE projects ADD COLUMN circuit_breaker_pattern_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN retry_policy_config TEXT;
ALTER TABLE projects ADD COLUMN database_sharding_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN storage_tier_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN content_delivery_network_used BOOLEAN;
ALTER TABLE projects ADD COLUMN session_timeout_minutes INT;
ALTER TABLE projects ADD COLUMN geo_fencing_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN traffic_shaping_policy VARCHAR(100);
ALTER TABLE projects ADD COLUMN load_balancer_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN failover_strategy VARCHAR(100);
ALTER TABLE projects ADD COLUMN disaster_recovery_rto_minutes INT;
ALTER TABLE projects ADD COLUMN disaster_recovery_rpo_minutes INT;
ALTER TABLE projects ADD COLUMN data_retention_policy_years INT;
ALTER TABLE projects ADD COLUMN regulatory_body_audit_date DATE;
ALTER TABLE projects ADD COLUMN ethics_review_completed BOOLEAN;
ALTER TABLE projects ADD COLUMN carbon_footprint_kg_co2 NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN green_energy_certified BOOLEAN;
ALTER TABLE projects ADD COLUMN supplier_diversity_score INT;
ALTER TABLE projects ADD COLUMN public_relations_impact_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN strategic_alignment_score INT;
ALTER TABLE projects ADD COLUMN executive_sponsor_name VARCHAR(255)