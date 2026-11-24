DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'active',
    phone_number VARCHAR(20),
    address TEXT,
    timezone VARCHAR(50) DEFAULT 'UTC',
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    status VARCHAR(50),
    metadata TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    assignment_date TIMESTAMP WITH TIME ZONE,
    is_primary BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

ALTER TABLE users ADD COLUMN social_security_hash TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, code, budget, head_of_department, description) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Manager', 'Core engineering and development');
INSERT INTO departments (name, code, budget, head_of_department, description) VALUES ('Marketing', 'MKT', 250000.00, 'Bob Lead', 'Public relations and outreach');

INSERT INTO users (username, email, full_name, department_id, role) VALUES ('jdoe', 'john@example.com', 'John Doe', 1, 'admin');
INSERT INTO users (username, email, full_name, department_id, role) VALUES ('asmith', 'alice@example.com', 'Alice Smith', 1, 'developer');

INSERT INTO projects (project_name, start_date, lead_id, status, budget_allocated) VALUES ('Migration Alpha', '2023-01-01', 1, 'in-progress', 100000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (1, 'Setup DB', 2, 'in-progress', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) VALUES (1, 'Write Queries', 2, 'pending', 120);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial migration setup complete');

CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_projects_lead ON projects(lead_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_user ON project_tasks(assigned_to);

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead Developer');

UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE project_tasks SET status = 'completed' WHERE id = 1;

DELETE FROM task_comments WHERE id = 999999;

COMMIT;