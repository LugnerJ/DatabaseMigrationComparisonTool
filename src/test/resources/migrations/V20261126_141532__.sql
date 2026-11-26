DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    hired_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A'), ('Human Resources', 'Building B'), ('Sales', 'Building C');
INSERT INTO users (username, email, dept_id, role, salary_grade) VALUES ('jdoe', 'jdoe@corp.com', 1, 'Admin', 5), ('asmith', 'asmith@corp.com', 1, 'Dev', 3), ('bwayne', 'bwayne@corp.com', 2, 'Manager', 7);
INSERT INTO projects (title, budget, status) VALUES ('Project Alpha', 50000.00, 'Active'), ('Project Beta', 75000.00, 'Planning');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema', 1), (1, 'API Integration', 2), (2, 'Frontend Design', 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1), (2, 2);
INSERT INTO project_memberships (project_id, user_id) VALUES (1, 1), (1, 2), (2, 3);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_memberships ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN hours_spent NUMERIC(5,2);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN approval_date DATE;
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN work_type VARCHAR(50);
ALTER TABLE users ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE users ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN feedback TEXT;
ALTER TABLE users ADD COLUMN portal_access BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN time_off_taken_during_task NUMERIC(5,2);
ALTER TABLE users ADD COLUMN mentor_user_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_framework_used VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_manager_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN extra_comment TEXT;
ALTER TABLE users ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE users ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE task_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN annual_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN hours_requested NUMERIC(5,2);
ALTER TABLE users ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN profit_margin_target NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN waste_disposal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN performance_review_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_mitigation_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN training_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN partner_org_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feature_flag_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours_code VARCHAR(10);
ALTER TABLE users ADD COLUMN total_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lifecycle_stage VARCHAR(50)