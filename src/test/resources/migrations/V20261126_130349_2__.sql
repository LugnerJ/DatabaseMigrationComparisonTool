DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE junior_dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT ON employees TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;
GRANT SELECT ON project_tasks TO junior_dev_user;

GRANT manager_role TO junior_dev_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN current_salary_grade INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN tech_stack_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_external_task BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN audit_log_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN expected_output_format VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN storage_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN security_classification INTEGER;
ALTER TABLE project_tasks ADD COLUMN requires_vpn BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN escalation_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE project_tasks ADD COLUMN related_ticket_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN capacity_allocated_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN access_level_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioning_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN software_license_requirement TEXT;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN desk_location_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN equipment_return_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_metric_target NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_potential_amount NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN emergency_access_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN active_status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN peer_feedback_note TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_feedback_note TEXT;
ALTER TABLE project_assignments ADD COLUMN certification_id_link INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_allocation_priority INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN partner_org_code VARCHAR(20)