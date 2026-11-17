DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50),
    performance_score INTEGER,
    skills TEXT[]
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    difficulty_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);
CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_role;
GRANT SELECT ON TABLE departments TO staff_role;
GRANT SELECT ON TABLE employees TO staff_role;
GRANT SELECT, UPDATE ON TABLE tasks TO staff_role;
GRANT SELECT, INSERT ON TABLE task_comments TO staff_role;
GRANT staff_role TO app_user_viewer;
GRANT manager_role TO app_user_admin;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER DEFAULT 50;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(10,2);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN tags TEXT[];
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);