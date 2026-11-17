DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    head_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (name, dept_id, budget) VALUES ('Cloud Migration', 1, 50000.00);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Setup VPC', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Database Init', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Migration Scripting', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Data Validation', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'UAT Testing', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Final Deployment', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Cleanup', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Monitoring', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Security Review', 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE departments ADD COLUMN budget_code TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN reference_url TEXT;

UPDATE project_tasks SET estimated_hours = 10, actual_hours = 8 WHERE status = 'pending';
UPDATE projects SET budget = budget * 1.1 WHERE name = 'Cloud Migration';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, assigned_to) SELECT project_id, 'Generic Task ' || generate_series(1, 20), 1 FROM projects WHERE name = 'Cloud Migration';

ALTER TABLE projects RENAME COLUMN name TO project_title;
ALTER TABLE departments RENAME COLUMN name TO department_name;

-- Complex update logic with subqueries
UPDATE project_tasks SET priority = 5 WHERE project_id IN (SELECT project_id FROM projects WHERE project_title = 'Cloud Migration');

-- Ensuring consistency
DELETE FROM project_tasks WHERE title LIKE 'Generic Task%';

-- Finalizing structural changes
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN head_of_department_email TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN milestone_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN visibility_scope TEXT;
ALTER TABLE project_tasks ADD COLUMN severity TEXT;
ALTER TABLE project_tasks ADD COLUMN incident_ref TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN impact_analysis TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status TEXT;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_id TEXT;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id TEXT;
ALTER TABLE project_tasks ADD COLUMN cost_center TEXT;
ALTER TABLE project_tasks ADD COLUMN budget_override_amount NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_zone TEXT;
ALTER TABLE project_tasks ADD COLUMN language_code TEXT;
ALTER TABLE project_tasks ADD COLUMN encoding_type TEXT;
ALTER TABLE project_tasks ADD COLUMN access_level_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_provider_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN logging_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN encryption_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN secondary_contact_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN tertiary_contact_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN release_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feature_flag_id TEXT;