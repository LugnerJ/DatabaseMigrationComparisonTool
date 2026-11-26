DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Software Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Senior Engineer');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 2, '2019-11-01', 70000, 'Marketing Specialist');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (2, 'New Brand Launch', '2023-06-01', '2023-09-30', 'Planned', 2);

INSERT INTO tasks VALUES (1001, 1, 'Infrastructure Setup', 101, '2023-02-01 17:00:00', 3);
INSERT INTO tasks VALUES (1002, 1, 'Database Optimization', 102, '2023-03-01 17:00:00', 5);
INSERT INTO tasks VALUES (1003, 2, 'Market Research', 103, '2023-06-15 17:00:00', 2);

INSERT INTO task_comments VALUES (5001, 1001, 102, 'Initial setup looks good', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1002, 101, 'Need more index testing', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (9001, 1, 101, 'Lead Dev', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9002, 1, 102, 'Architect', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9003, 2, 103, 'Manager', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN primary_system VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN benefits_package_id INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN project_board_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN career_path_plan TEXT;
ALTER TABLE departments ADD COLUMN supply_vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_usage_metric NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE employees ADD COLUMN commute_time_minutes INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_protocol TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE departments ADD COLUMN cleaning_service_id INTEGER;
ALTER TABLE projects ADD COLUMN project_maturity_model_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN mail_room_routing_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN funding_source_id INTEGER;
ALTER TABLE tasks ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN signage_template_id INTEGER;
ALTER TABLE projects ADD COLUMN knowledge_base_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE employees ADD COLUMN equipment_issued_log TEXT;
ALTER TABLE departments ADD COLUMN reception_desk_contact VARCHAR(50);
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE tasks ADD COLUMN workflow_state_id INTEGER;
ALTER TABLE employees ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE departments ADD COLUMN archive_storage_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN procurement_order_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN access_card_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_point VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE departments ADD COLUMN waste_management_company VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN failure_log_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN visitor_protocol_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level INTEGER;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN networking_gear_model VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_rights_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN error_handling_logic TEXT;
ALTER TABLE employees ADD COLUMN hardware_refresh_year INTEGER;
ALTER TABLE departments ADD COLUMN lease_agreement_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_control_repo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN source_code_branch_name VARCHAR(50)