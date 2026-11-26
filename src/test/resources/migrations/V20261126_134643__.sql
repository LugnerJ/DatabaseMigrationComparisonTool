DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    location_office VARCHAR(100),
    max_employees INTEGER DEFAULT 100
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    hired_date DATE,
    salary_grade INTEGER,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT,
    is_required BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50),
    due_date DATE,
    complexity_score INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_milestones TO manager_user;
GRANT SELECT ON departments, users TO manager_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN department_origin_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_work_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN is_testable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN weekly_meeting_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE project_milestones ADD COLUMN weight_factor NUMERIC(5, 2);
ALTER TABLE project_milestones ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN jira_ticket_reference VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN is_milestone_flexible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN contingency_days INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN has_attachments BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN can_edit_tasks BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN can_delete_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN onboarding_date DATE;
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE project_assignments ADD COLUMN status_report_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN external_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN benefit_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_training_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN vault_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vpn_profile_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN git_repository_access BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN slack_user_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN zoom_account_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_review_cycle VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_performance_score NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN career_path_tag VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_internship BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN internship_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN final_review_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN conversion_offer_made BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_budget_cap NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN spending_limit_daily NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN travel_allowance_included BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN expense_code_default VARCHAR(50)