DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    head_of_department VARCHAR(100)
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES team_members(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    allocated_hours INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES team_members(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_points INTEGER,
    actual_points INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES team_members(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    parent_comment_id INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    member_id INTEGER REFERENCES team_members(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_account;
GRANT SELECT, INSERT, UPDATE ON team_members TO service_account;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_account;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON team_members TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget, region_code, head_of_department) VALUES ('Engineering', 500000.00, 'US-W', 'Alice Smith');
INSERT INTO departments (name, budget, region_code, head_of_department) VALUES ('Marketing', 250000.00, 'US-E', 'Bob Jones');
INSERT INTO team_members (department_id, full_name, email, job_title, salary_grade) VALUES (1, 'John Doe', 'john.doe@corp.com', 'Senior Developer', 5);
INSERT INTO team_members (department_id, full_name, email, job_title, salary_grade) VALUES (1, 'Jane Roe', 'jane.roe@corp.com', 'DevOps Engineer', 4);
INSERT INTO projects (owner_id, project_name, status, priority_level, allocated_hours) VALUES (1, 'Database Migration', 'In Progress', 1, 120);
INSERT INTO tasks (project_id, assigned_to, title, estimated_points, actual_points) VALUES (1, 1, 'Schema Design', 8, 5);
INSERT INTO tasks (project_id, assigned_to, title, estimated_points, actual_points) VALUES (1, 2, 'Migration Scripting', 13, 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial review of the schema design looks solid.');
INSERT INTO project_assignments (project_id, member_id, role_description, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_assignments (project_id, member_id, role_description, is_lead) VALUES (1, 2, 'Lead Developer', FALSE);
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_location VARCHAR(200);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_spent INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS skills TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS availability_percentage INTEGER;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS department_override INTEGER;
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS employment_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_override NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS resolved_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE team_members ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS git_branch_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reporter_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER DEFAULT 0;