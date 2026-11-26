DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, 'Software Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000, 'Lead Developer');
INSERT INTO projects (name, description, priority, status) VALUES ('Cloud Migration', 'Migrating services to AWS', 1, 'in-progress');
INSERT INTO tasks (project_id, assigned_to, title, description, estimated_hours) VALUES (1, 1, 'Setup VPC', 'Configure network interfaces', 10);
INSERT INTO tasks (project_id, assigned_to, title, description, estimated_hours) VALUES (1, 2, 'IAM Roles', 'Configure security policies', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial review completed');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Infrastructure Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Security Consultant');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_id_string TEXT;
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN room_number TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE projects ADD COLUMN roadmap_link TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocking_issues TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE task_comments ADD COLUMN urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN email_alias TEXT;
ALTER TABLE departments ADD COLUMN contact_number TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages TEXT;
ALTER TABLE projects ADD COLUMN sprint_frequency TEXT;
ALTER TABLE projects ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE tasks ADD COLUMN effort_level INTEGER;
ALTER TABLE tasks ADD COLUMN risk_factor INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN replied_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date_planned DATE;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN external_code TEXT;
ALTER TABLE employees ADD COLUMN security_clearance TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN tech_stack TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE task_comments ADD COLUMN system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flags INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id TEXT;