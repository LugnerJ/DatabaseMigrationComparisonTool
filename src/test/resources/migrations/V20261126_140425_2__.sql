DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget_code TEXT,
    head_of_department TEXT,
    location_building TEXT,
    floor_number INTEGER,
    office_count INTEGER,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    role_title TEXT,
    salary_grade INTEGER,
    hire_date DATE,
    years_of_experience INTEGER,
    performance_rating NUMERIC(3, 2),
    is_full_time BOOLEAN DEFAULT true,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    actual_spent NUMERIC(15, 2),
    status TEXT,
    priority_level INTEGER,
    project_code TEXT,
    is_confidential BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    status TEXT,
    is_blocking BOOLEAN DEFAULT false,
    task_sequence_number INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT false,
    sentiment_score NUMERIC(4, 2),
    was_edited BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE,
    role_in_project TEXT,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN postal_code TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN client_email TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider TEXT;
ALTER TABLE projects ADD COLUMN deployment_region TEXT;
ALTER TABLE projects ADD COLUMN architecture_type TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epics_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN bug_severity INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT false;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address_origin TEXT;
ALTER TABLE task_comments ADD COLUMN device_info TEXT;
ALTER TABLE task_comments ADD COLUMN session_id TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension TEXT;
ALTER TABLE departments ADD COLUMN fax_number TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT true;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager TEXT;
ALTER TABLE project_assignments ADD COLUMN exit_interview_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN total_earned_bonus NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN review_status TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;