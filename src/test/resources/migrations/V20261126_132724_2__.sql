DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (author_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role_name VARCHAR(50),
    allocated_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN quality_standard_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies_task_ids TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN contractual_rate_per_hour NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN verification_token VARCHAR(64);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4,2);
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN cross_reference_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cross_charge_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN creation_source_system VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN last_modified_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN health_screening_date DATE;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shadow_cost_centre VARCHAR(50);
ALTER TABLE departments ADD COLUMN management_team_structure TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags_list TEXT;
ALTER TABLE task_comments ADD COLUMN threading_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_level_id INTEGER;
ALTER TABLE departments ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3,1);
ALTER TABLE departments ADD COLUMN facilities_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_id_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_eligible_date DATE;
ALTER TABLE tasks ADD COLUMN reference_link_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN ip_address_origin VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN assignment_type_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN;
ALTER TABLE tasks ADD COLUMN automated_testing_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN message_hash VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_fluency_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN workflow_template_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_deadline TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN audit_trail_sequence_no INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_social_profile_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_model_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_matrix_id INTEGER;
ALTER TABLE task_comments ADD COLUMN notification_sent_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_billing_group_id INTEGER;
ALTER TABLE departments ADD COLUMN safety_officer_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_method_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN emergency_assembly_point VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN board_approval_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN progress_snapshot_id INTEGER;
ALTER TABLE task_comments ADD COLUMN response_delay_seconds INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_tier_id INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_certificate_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set_array TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN thread_status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN engagement_type_code VARCHAR(10)