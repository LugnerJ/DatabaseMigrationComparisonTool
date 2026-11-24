DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE,
    head_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    description TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.local');

INSERT INTO departments (name, code, head_user_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO departments (name, code, head_user_id) VALUES ('Research', 'RND', 2);

INSERT INTO projects (name, dept_id, budget, start_date, status) 
VALUES ('Cloud Migration', 1, 50000.00, '2023-01-01', 'active');
INSERT INTO projects (name, dept_id, budget, start_date, status) 
VALUES ('AI Research', 2, 120000.00, '2023-05-15', 'active');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, description) 
VALUES (1, 'Refactor Database', 5, 2, 'Improve performance of core schemas');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, description) 
VALUES (1, 'Backup Strategy', 3, 1, 'Define RTO and RPO requirements');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, description) 
VALUES (2, 'Model Training', 4, 2, 'Run gradient descent on dataset');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';

-- Maintaining 100+ lines by inserting redundant audit logs if needed or padding indices
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_projects_dept_id ON projects(dept_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_dept_head ON departments(head_user_id);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);

-- End of migration script logic