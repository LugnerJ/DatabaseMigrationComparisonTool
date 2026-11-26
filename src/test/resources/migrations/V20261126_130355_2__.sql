DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    location_id INTEGER,
    head_count_limit INTEGER,
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    phone_number VARCHAR(20),
    employee_id UUID DEFAULT gen_random_uuid(),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[],
    is_confidential BOOLEAN DEFAULT FALSE,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    severity_index INTEGER DEFAULT 1,
    task_type VARCHAR(50),
    last_updated_by INTEGER REFERENCES users(id),
    completion_notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, code, budget_limit, head_count_limit, description) 
VALUES ('Engineering', 'ENG-001', 500000.00, 50, 'Software Development Department');
INSERT INTO departments (name, code, budget_limit, head_count_limit, description) 
VALUES ('Human Resources', 'HR-002', 150000.00, 10, 'Recruitment and Personnel');
INSERT INTO departments (name, code, budget_limit, head_count_limit, description) 
VALUES ('Marketing', 'MKT-003', 250000.00, 20, 'Public Relations and Advertising');

INSERT INTO users (username, email, role, is_admin, bio) 
VALUES ('admin_user', 'admin@corp.com', 'Superuser', TRUE, 'System Administrator');
INSERT INTO users (username, email, role, is_admin, bio) 
VALUES ('john_doe', 'john@corp.com', 'Manager', FALSE, 'Lead Project Manager');

INSERT INTO projects (name, owner_id, department_id, start_date, budget_allocated, status, priority, tags) 
VALUES ('Migration Project', 2, 1, '2023-01-01', 100000.00, 'In Progress', 1, ARRAY['Database', 'Infrastructure']);
INSERT INTO projects (name, owner_id, department_id, start_date, budget_allocated, status, priority, tags) 
VALUES ('Hiring Drive', 2, 2, '2023-02-01', 20000.00, 'Planning', 2, ARRAY['Recruitment', 'Operations']);

INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours, priority_level) 
VALUES (1, 2, 'Setup Schema', 'Define table structures and indexes', '2023-01-15', 40, 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours, priority_level) 
VALUES (1, 2, 'Data Cleaning', 'Normalize legacy data entries', '2023-01-20', 20, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, title, description, due_date, estimated_hours, priority_level) 
VALUES (2, 2, 'Interview Candidates', 'Schedule initial phone screens', '2023-02-15', 10, 'High');

ALTER TABLE users ADD COLUMN phone_extension INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(255);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 'low';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id UUID;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE users ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT TRUE;