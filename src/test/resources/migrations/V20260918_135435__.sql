DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE,
    salary_grade INTEGER,
    access_level INTEGER,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id),
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    contract_value NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    fte_percentage INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    phase_name VARCHAR(50),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    priority_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE,
    category_label VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_type VARCHAR(50),
    effective_date DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 500000.00, TRUE, 'Alice Smith', NULL, 1, 10);
INSERT INTO users VALUES (1, 'jsmith', 'jsmith@example.com', 1, 'John', 'Smith', '2020-01-01', 5, 2, CURRENT_TIMESTAMP, FALSE, 'Building A', '555-0101', 'j.smith@work.com', 'Senior Developer');
INSERT INTO projects VALUES (1, 'Alpha Project', 'High priority core project', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS', 1, 'Acme Corp', 1000, 200, 150000.00, 1, TRUE, 'NA');

UPDATE projects SET status_code = 'COMPLETED' WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE departments SET manager_name = 'Bob Jones' WHERE dept_id = 1;
UPDATE project_tasks SET priority_score = 10 WHERE project_id = 1;
UPDATE project_milestones SET is_completed = TRUE WHERE milestone_id = 1;
UPDATE project_members SET fte_percentage = 100 WHERE project_id = 1;

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_score, is_blocked, start_time, end_time, category_label) VALUES (1, 1, 'Initial Setup', 1, 5, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Dev');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text, posted_at, is_internal) VALUES (1, 1, 1, 'Setup complete', CURRENT_TIMESTAMP, TRUE);

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN skills TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_effort NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_effort NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN weight_factor NUMERIC(5, 2);
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(500);

REVOKE ALL ON TABLE task_comments FROM app_user_read;
GRANT SELECT ON TABLE task_comments TO app_user_read;