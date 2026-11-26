DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_employee_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    home_address TEXT,
    date_of_birth DATE,
    ssn_hash VARCHAR(64),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    client_name VARCHAR(255),
    project_code VARCHAR(50) UNIQUE,
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    tags VARCHAR(255)[]
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER,
    blocker_id INTEGER,
    created_by INTEGER REFERENCES employees(id),
    progress_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergy_notes TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_number INTEGER;
ALTER TABLE departments ADD COLUMN public_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_extension INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN safety_officer_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_framework VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_strategy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_of INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN actual_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN actual_end TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN patch_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_users INTEGER[];
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN daily_rate NUMERIC(12,2);
ALTER TABLE project_assignments ADD COLUMN currency VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;