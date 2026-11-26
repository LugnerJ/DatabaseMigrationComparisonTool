DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT ON employees TO team_lead;
GRANT SELECT, UPDATE ON projects TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;
GRANT SELECT, INSERT ON task_comments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO team_lead;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 120000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 95000, 'Junior Developer');
INSERT INTO projects (title, description, status, department_id) VALUES ('Database Migration', 'Migrating systems to PostgreSQL', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (1, 'Schema Design', 1, TRUE);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (1, 'Data Import', 2, FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema design finalized.');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 80);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN contact_info VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN audit_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN time_logged INTERVAL;