DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    location_city VARCHAR(100),
    department_description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_street TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(200),
    is_confidential BOOLEAN DEFAULT FALSE,
    notes TEXT,
    estimated_hours INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    complexity_rating INTEGER,
    dependency_task_id INTEGER REFERENCES tasks(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(50) DEFAULT 'public'
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    assignment_start_date DATE,
    assignment_end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE ROLE app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_write_user;
ALTER TABLE departments ADD COLUMN internal_reference_number INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN compliance_status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE departments ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN quarterly_goal_summary TEXT;
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN project_count_cache INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_clearance_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN timezone_offset INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN system_access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_estimate INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN q1_milestone_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN q2_milestone_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN q3_milestone_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN q4_milestone_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_effort_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_effort_hours INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE tasks ADD COLUMN iteration_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN word_count INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address_origin VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level_evaluated VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_multiplier NUMERIC(3, 2) DEFAULT 1.00;
ALTER TABLE project_assignments ADD COLUMN total_hours_accrued INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_granted_to_repository BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_contribution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_access_vpn_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hardware_provision_id VARCHAR(50);