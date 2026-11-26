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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20),
    start_date DATE,
    end_date DATE,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    timestamp TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_at DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN internal_note TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id_ref INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN linked_document_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN labor_rate_hourly NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN blockers_text TEXT;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN resolution_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date_override DATE;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_proficiency VARCHAR(20);
ALTER TABLE departments ADD COLUMN sub_unit_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN description_summary TEXT;
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_balance INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE projects ADD COLUMN access_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_override VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN flag_reason TEXT;
ALTER TABLE task_comments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_prefix VARCHAR(10);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN launch_quarter VARCHAR(10);
ALTER TABLE tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(20)