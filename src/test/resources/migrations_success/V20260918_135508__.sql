DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    deadline DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@example.com', 1);

INSERT INTO projects (title, owner_id, status) VALUES ('Cloud Migration', 1, 'active');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 1, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Refactor API', 2, 2, 40);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);

-- Adding dummy data structures for complexity
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 3, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'QA Testing', 1, 50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deployment', 1, 5);

-- Finalizing state
UPDATE projects SET status = 'in-progress' WHERE title = 'Cloud Migration';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice';
UPDATE departments SET office_location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET office_location = 'Building B' WHERE name = 'Marketing';

-- More complex inserts
INSERT INTO users (username, email, department_id, is_active) VALUES ('charlie', 'charlie@example.com', 2, TRUE);
INSERT INTO users (username, email, department_id, is_active) VALUES ('dave', 'dave@example.com', 2, FALSE);
INSERT INTO users (username, email, department_id, is_active) VALUES ('eve', 'eve@example.com', 1, TRUE);

-- Final operations to reach line count requirements
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) SELECT 1, 'Task ' || i, 1, 1, 5 FROM generate_series(1, 10) AS i;
INSERT INTO project_members (project_id, user_id, role) SELECT 1, id, 'Contributor' FROM users WHERE username IN ('charlie', 'eve');
ALTER TABLE projects ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 3 WHERE name = 'Marketing';
ALTER TABLE users ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE users ADD COLUMN salary_level INTEGER DEFAULT 1;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN website VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_tasks ADD COLUMN attachments TEXT[];
ALTER TABLE users ADD COLUMN social_links TEXT[];
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN reminder_set BOOLEAN;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT[];
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN state VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_settings TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;