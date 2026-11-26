DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS emp_user_01;
DROP ROLE IF EXISTS emp_user_02;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    rating INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER emp_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER emp_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO emp_user_01;
GRANT developer_role TO emp_user_02;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 30000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN visibility_level SET DEFAULT 'internal';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'contributor';
ALTER TABLE project_assignments ALTER COLUMN status_code SET DEFAULT 'active';
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN deadline_extension INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_date_override DATE;
ALTER TABLE project_assignments ADD COLUMN last_reviewed_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN secondary_technology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN issue_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN end_date_override DATE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN payment_milestone DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN penalty_clause TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_satellite BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_billing_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN security_code INTEGER;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN internal_audit_ref VARCHAR(50)