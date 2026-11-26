DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    department_code VARCHAR(10),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    priority_rank INTEGER,
    tags TEXT[],
    meta_data JSON,
    project_status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours REAL,
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    audit_log TEXT,
    created_by VARCHAR(100),
    modified_by VARCHAR(100),
    category_id INTEGER,
    sub_category_name VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'Admin', 'Root');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Alpha Project', 'Core architecture migration', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Initial setup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Database schema design', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('User role configuration', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Security audit', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Integration testing', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('UAT validation', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Final deployment', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Maintenance phase', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Documentation update', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Cleanup scripts', 1);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN custom_theme_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage REAL;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN flag_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN server_instance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN patch_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN target_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_tests_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN code_coverage_percentage REAL;
ALTER TABLE project_tasks ADD COLUMN sonar_analysis_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN security_scan_result VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_check_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN data_privacy_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN architecture_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN business_justification TEXT;
ALTER TABLE project_tasks ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_capacity_impact REAL;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN lead_developer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN release_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deployment_window_end TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN post_deployment_verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN incident_response_plan_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN downtime_expected BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN communication_plan_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN customer_support_notified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN marketing_notified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN training_material_updated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN knowledge_base_updated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN final_signoff_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_system_migration BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_cleanup_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_archiving_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN session_log_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN execution_order_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_policy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_threshold REAL;
ALTER TABLE project_tasks ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN debug_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN container_image_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN database_migration_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN api_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN schema_validation_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN latency_impact_expected BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN throughput_requirement_met BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cache_invalidation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN configuration_change_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN canary_deployment_id VARCHAR(100)