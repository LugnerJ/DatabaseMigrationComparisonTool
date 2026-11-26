DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
INSERT INTO departments (department_id, department_name, location, budget, manager_id) VALUES (1, 'Engineering', 'Building A', 500000.00, 101);
INSERT INTO departments (department_id, department_name, location, budget, manager_id) VALUES (2, 'HR', 'Building B', 150000.00, 102);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_id) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000.00, TRUE, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 88000.00, TRUE, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (501, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO project_members (member_id, project_id, employee_id, role, assigned_at) VALUES (1, 501, 101, 'Lead', '2023-01-01 09:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, is_completed, assigned_to) VALUES (1001, 501, 'Setup DB', 1, '2023-02-01 17:00:00', TRUE, 101);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN related_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN watcher_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN document_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN access_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN downtime_impact BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peak_load_expected INTEGER;
ALTER TABLE project_tasks ADD COLUMN capacity_requirement INTEGER;
ALTER TABLE project_tasks ADD COLUMN bandwidth_usage_kbps INTEGER;
ALTER TABLE project_tasks ADD COLUMN energy_consumption_watts INTEGER;
ALTER TABLE project_tasks ADD COLUMN cooling_requirement_cfms INTEGER;
ALTER TABLE project_tasks ADD COLUMN power_redundancy_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN rack_position VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_vendor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN firmware_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN support_contract_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN service_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN next_maintenance_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_maintenance_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN lifecycle_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN decommissioning_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN salvage_value NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN disposal_method VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN disposal_cost NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN health_safety_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN patent_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN copyright_holder VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN licensing_model VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN royalty_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN trademark_registration_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN export_control_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN geopolitical_risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN emergency_override_code VARCHAR(20)