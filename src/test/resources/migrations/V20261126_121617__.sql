DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_estimate NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT INSERT ON task_comments TO developer_role;

GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 300000.00);

INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('alice_dev', 'alice@company.com', 'Alice', 'Smith', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bob_mgr', 'bob@company.com', 'Bob', 'Jones', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('charlie_des', 'charlie@company.com', 'Charlie', 'Brown', 2);

INSERT INTO projects (title, description, owner_id, status, budget_estimate) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 2, 'in-progress', 75000.00);
INSERT INTO projects (title, description, owner_id, status, budget_estimate) VALUES ('UI Overhaul', 'Redesign the customer portal', 2, 'planned', 45000.00);

INSERT INTO tasks (project_id, assigned_to, title, description, deadline, severity) VALUES (1, 1, 'Setup VPC', 'Configure network infrastructure', '2023-12-31 23:59:59+00', 'high');
INSERT INTO tasks (project_id, assigned_to, title, description, deadline, severity) VALUES (1, 1, 'Data Migration', 'Move database schemas', '2024-01-15 23:59:59+00', 'critical');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'VPC configuration started.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Please prioritize the security groups.');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Project Manager');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN note TEXT;

COMMENT ON TABLE users IS 'Table storing core user credentials and profiles';
COMMENT ON TABLE projects IS 'Table storing project definitions and statuses';
COMMENT ON COLUMN projects.budget_estimate IS 'Projected total cost for the project';
COMMENT ON COLUMN tasks.severity IS 'Task urgency level';

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user;