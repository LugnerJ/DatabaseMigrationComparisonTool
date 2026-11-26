DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_enabled BOOLEAN DEFAULT TRUE,
    profile_data TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    notes TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_in_project VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    priority_level VARCHAR(20)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON users TO manager_user;
GRANT SELECT ON departments TO manager_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS employee_code VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_building VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS desk_number VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS hire_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS termination_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS is_remote BOOLEAN;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_revenue NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_clearance_required VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS facility_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_floor INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS operational_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS max_headcount INTEGER;

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS time_zone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skills_used TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS comments TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);