DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_by INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    client_name VARCHAR(255),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(id),
    complexity_level INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_task VARCHAR(100)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_on_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE users ADD COLUMN social_security_hash TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(255);
ALTER TABLE departments ADD COLUMN audit_trail_log TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE task_assignments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE users RENAME COLUMN modified_at TO last_updated;
ALTER TABLE projects RENAME COLUMN version_number TO schema_version;
ALTER TABLE tasks RENAME COLUMN details TO task_description;
ALTER TABLE departments RENAME COLUMN code TO department_code;
ALTER TABLE task_comments RENAME COLUMN content TO comment_body;
ALTER TABLE task_assignments RENAME COLUMN role_in_task TO assignment_role;
ALTER TABLE project_assignments RENAME COLUMN role_on_project TO project_role;
ALTER TABLE users ADD COLUMN timezone_offset INTERVAL;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN sub_unit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_assignments ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contribution_percentage INTEGER;
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE departments ADD COLUMN organizational_level INTEGER;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_code VARCHAR(20);
ALTER TABLE users ADD COLUMN primary_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN language_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE task_assignments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN language_code VARCHAR(10)