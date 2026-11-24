DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    reports_to INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INTEGER,
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    priority VARCHAR(20)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Design', 'Building B', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15', 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22', 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2022-06-10', 'Designer');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level, total_budget) VALUES (500, 'Alpha Platform', '2023-01-01', '2023-12-31', 101, 'In Progress', 1, 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level, total_budget) VALUES (501, 'Beta UI', '2023-02-01', '2023-08-01', 101, 'Planning', 2, 50000.00);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (1, 500, 102, 'Database Schema Design', '2023-05-01 17:00:00', FALSE, 20, 0, 5, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (2, 500, 102, 'API Implementation', '2023-06-01 17:00:00', FALSE, 40, 0, 8, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (3, 501, 103, 'User Flow Wireframes', '2023-04-15 17:00:00', FALSE, 15, 0, 3, 'Medium');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (4, 500, 102, 'Unit Testing', '2023-11-01 17:00:00', FALSE, 30, 0, 7, 'Medium');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (5, 501, 103, 'Mockup Prototypes', '2023-07-01 17:00:00', FALSE, 25, 0, 4, 'Medium');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (6, 500, 101, 'Code Review', '2023-12-01 17:00:00', FALSE, 10, 0, 2, 'Low');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (7, 500, 102, 'Fixing Bugs', '2023-12-15 17:00:00', FALSE, 50, 0, 9, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (8, 501, 103, 'Asset Export', '2023-07-15 17:00:00', FALSE, 5, 0, 1, 'Low');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (9, 500, 101, 'System Integration', '2023-12-20 17:00:00', FALSE, 60, 0, 10, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, is_completed, estimated_hours, actual_hours, complexity_score, priority) VALUES (10, 501, 103, 'Stakeholder Demo', '2023-07-25 17:00:00', FALSE, 8, 0, 2, 'Medium');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN flag_reason VARCHAR(255);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN car_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(512);
ALTER TABLE departments ADD COLUMN cafeteria_access BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE employees ADD COLUMN wifi_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN slack_thread_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN fitness_tracker_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN training_required_hours INTEGER;
ALTER TABLE projects ADD COLUMN certification_required VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN actual_cost_currency VARCHAR(10);
ALTER TABLE departments ADD COLUMN fire_extinguisher_count INTEGER;
ALTER TABLE departments ADD COLUMN emergency_assembly_point VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_correction BOOLEAN;
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_step_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN occupancy_limit INTEGER;
ALTER TABLE departments ADD COLUMN ventilation_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regression_suite_link VARCHAR(512);
ALTER TABLE departments ADD COLUMN primary_contact_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN secondary_contact_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_alias VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders_count INTEGER;
ALTER TABLE projects ADD COLUMN external_links TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_threshold_hours INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN supply_vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN public_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN zendesk_ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN key_card_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN sensor_node_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN portal_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_center_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN definition_of_done_id INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN eco_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN carbon_footprint_index NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN bike_commuter_allowance BOOLEAN;
ALTER TABLE projects ADD COLUMN green_initiatives_active BOOLEAN;
ALTER TABLE projects ADD COLUMN offset_program_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN carbon_equivalent_saved NUMERIC(10, 3);
ALTER TABLE departments ADD COLUMN virtual_meeting_room_link VARCHAR(512);
ALTER TABLE departments ADD COLUMN local_holiday_calendar_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_work_start_time TIME;
ALTER TABLE employees ADD COLUMN preferred_work_end_time TIME;
ALTER TABLE projects ADD COLUMN customer_satisfaction_target NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN feedback_collection_interval_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN user_story_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_velocity_points INTEGER;
ALTER TABLE departments ADD COLUMN air_quality_sensor_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN temperature_setpoint_celsius NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN ergonomic_equipment_list TEXT;
ALTER TABLE employees ADD COLUMN special_needs_accommodations TEXT;
ALTER TABLE projects ADD COLUMN cross_functional_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_debt_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN refactoring_task_id VARCHAR(50)