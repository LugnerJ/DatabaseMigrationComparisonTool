DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN label VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_alert_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE task_comments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN shift_start TIME;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN completion_status INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE task_comments ADD COLUMN response_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN work_shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_compliance_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN public_note TEXT;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_assignments ADD COLUMN capacity_utilization_factor NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN q_a_lead_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_milestones ADD COLUMN phase_dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN business_value_score INTEGER DEFAULT 0;