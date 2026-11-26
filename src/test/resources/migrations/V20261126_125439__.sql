DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255),
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(id),
    description TEXT
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE TABLE project_assignments (
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (user_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN location_site VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN objective_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN;
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resource_cost NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN resource_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE users ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE projects ADD COLUMN region_impact VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_milestones ADD COLUMN success_metric VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN delivery_channel VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_level_required INTEGER;
ALTER TABLE users ADD COLUMN session_timeout_setting INTEGER;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_milestones ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN service_catalog_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_milestones ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE departments ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN source_repository_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN complexity_weight INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependency_chain VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN framework_used VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE project_milestones ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER