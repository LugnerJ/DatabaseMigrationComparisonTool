DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER,
    completion_percentage INTEGER
);

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-01', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-15', 82000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2019-07-20', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2022-11-05', 68000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', '2018-05-12', 72000.00);

INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000.00, 3);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Marketing', 'Building B', 250000.00, 2);

INSERT INTO projects (project_name, start_date, end_date, dept_id, status, total_estimated_hours) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress', 2000);
INSERT INTO projects (project_name, start_date, end_date, dept_id, status, total_estimated_hours) VALUES ('Brand Refresh', '2024-02-01', '2024-08-30', 2, 'Planning', 800);

INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 1, 'Developer', '2024-01-05');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 3, 'Lead', '2024-01-01');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (2, 2, 'Manager', '2024-02-01');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (2, 4, 'Designer', '2024-02-10');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completion_percentage) VALUES (1, 'Architecture Design', 3, '2024-02-01', 1, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completion_percentage) VALUES (1, 'Database Migration', 1, '2024-05-01', 2, 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completion_percentage) VALUES (2, 'Logo Design', 4, '2024-04-01', 1, 80);

GRANT SELECT ON employees, departments, projects, project_members, project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_lunch_spot VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE employees ADD COLUMN pet_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deployment_window VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN hardware_needed TEXT;
ALTER TABLE employees ADD COLUMN favorite_book VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN dream_vacation VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archival_policy VARCHAR(100);
ALTER TABLE employees ADD COLUMN personality_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN latency_requirement_ms INTEGER;
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN throughput_target VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN uptime_sla VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN memory_limit_mb INTEGER;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN cpu_priority_class VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN storage_mount_point VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE projects ADD COLUMN geo_fencing_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN network_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_equipment TEXT;
ALTER TABLE projects ADD COLUMN encrypted_storage_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN service_account_required BOOLEAN;
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_workspace_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cron_schedule VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN;
ALTER TABLE projects ADD COLUMN data_source_origin VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN timeout_limit_seconds INTEGER;
ALTER TABLE employees ADD COLUMN social_media_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_contractor_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN batch_processing_size INTEGER;
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE project_tasks ADD COLUMN error_threshold_percent INTEGER;
ALTER TABLE employees ADD COLUMN last_performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN archive_location_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN retry_logic_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE projects ADD COLUMN customer_support_tier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN api_version_compatibility VARCHAR(20);
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE employees ADD COLUMN remote_connection_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_tool_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN data_encryption_algorithm VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_role_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN traffic_expected_qps INTEGER;
ALTER TABLE project_tasks ADD COLUMN thread_count INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN downtime_tolerance_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_ruleset_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN service_dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_sharing_policy VARCHAR(50)