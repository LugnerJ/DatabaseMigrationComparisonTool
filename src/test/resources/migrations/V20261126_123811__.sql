DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50) DEFAULT 'employee'
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    team_name VARCHAR(100),
    level INTEGER DEFAULT 1,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255) NOT NULL,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 3,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE team_members ADD COLUMN specialty VARCHAR(100);
ALTER TABLE team_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Product', 'PROD', 'Building B');
INSERT INTO users (username, email, password_hash, role) VALUES ('admin_user', 'admin@company.com', 'hashed_val', 'admin');

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_department_code ON departments(code);

INSERT INTO projects (title, description, budget, status) VALUES ('System Migration', 'Migrate legacy data', 50000.00, 'active');

UPDATE projects SET progress_percentage = 10 WHERE title = 'System Migration';
UPDATE users SET bio = 'Senior developer' WHERE username = 'admin_user';

INSERT INTO project_tasks (task_name, priority, status) VALUES ('Setup DB', 1, 'in-progress');
INSERT INTO project_tasks (task_name, priority, status) VALUES ('Write Migrations', 1, 'in-progress');

DELETE FROM project_tasks WHERE estimated_hours IS NULL;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_id VARCHAR(50);

INSERT INTO team_members (user_id, team_name) VALUES (1, 'Backend Core');

CREATE INDEX idx_milestone_project ON project_milestones(project_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_task_priority ON project_tasks(priority);

UPDATE projects SET project_type = 'Infrastructure' WHERE title = 'System Migration';

ALTER TABLE users ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);

ANALYZE;