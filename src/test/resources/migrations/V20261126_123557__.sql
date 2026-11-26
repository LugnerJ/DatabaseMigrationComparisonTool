DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN secret_code_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN attachment_reference_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(30);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN primary_role_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN certification_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE departments ADD COLUMN external_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE task_comments ADD COLUMN original_message TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE task_comments ADD COLUMN last_edited_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_rate_of_return NUMERIC(10,4);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE task_comments ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN cross_functional_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_revenue_account_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_director_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_contract_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead_indicator BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN skills_inventory_json_blob TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info TEXT;
ALTER TABLE project_assignments ADD COLUMN team_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_window_end TIMESTAMP;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE employees ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_info TEXT;
ALTER TABLE task_comments ADD COLUMN source_application_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contingency_fund_amount NUMERIC(15,2);
ALTER TABLE task_comments ADD COLUMN character_count_metadata INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_sharing_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_text TEXT;
ALTER TABLE departments ADD COLUMN local_time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN message_priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_date_start DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE departments ADD COLUMN network_vlan_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list_json TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_date_end DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_iteration_number INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_zone_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN ip_address_whitelisted BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE task_comments ADD COLUMN deleted_by_admin BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billing_code_override VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50)