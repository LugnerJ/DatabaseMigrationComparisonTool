DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_title TEXT
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment TEXT,
    skill_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status TEXT DEFAULT 'planned',
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    due_date TIMESTAMP,
    assignee_id INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    contribution_percentage INTEGER
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, TRUE, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 2, TRUE, 'Manager');
INSERT INTO projects VALUES (500, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'active', 1);
INSERT INTO tasks VALUES (1001, 500, 'Database Setup', '2024-02-01', 101, 40, 35);
INSERT INTO task_comments VALUES (9001, 1001, 101, 'Initial setup completed', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 500, 101, 100);
INSERT INTO team_members VALUES (1, 101, 'Architect', 5);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN certification_status TEXT;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language TEXT DEFAULT 'English';
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN business_unit TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_status TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE projects ADD COLUMN archivation_date DATE;
ALTER TABLE tasks ADD COLUMN category_tag TEXT;
ALTER TABLE team_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN accounting_code TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN home_phone TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE team_members ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN assignment_type TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_signature_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name TEXT;
ALTER TABLE tasks ADD COLUMN verification_hash TEXT;
ALTER TABLE team_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_stage TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE employees ADD COLUMN education_degree TEXT;
ALTER TABLE projects ADD COLUMN partner_agency TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE team_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_access_level TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN is_active_branch BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN visa_status TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE team_members ADD COLUMN primary_skillset TEXT;
ALTER TABLE project_assignments ADD COLUMN start_effective_date DATE;
ALTER TABLE task_comments ADD COLUMN message_format TEXT;