DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500),
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES user_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON user_profiles TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 400000.00);
INSERT INTO departments (name, budget) VALUES ('Customer Support', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Legal', 120000.00);
INSERT INTO departments (name, budget) VALUES ('IT Services', 350000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 600000.00);

INSERT INTO user_profiles (username, email, department_id, status) VALUES ('admin_user', 'admin@example.com', 1, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('dev_lead', 'lead@example.com', 1, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('hr_manager', 'hr@example.com', 3, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('sales_rep', 'sales@example.com', 6, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('support_agent', 'support@example.com', 7, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('finance_lead', 'finance@example.com', 4, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('ops_manager', 'ops@example.com', 5, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('legal_counsel', 'legal@example.com', 8, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('it_admin', 'it@example.com', 9, 'active');
INSERT INTO user_profiles (username, email, department_id, status) VALUES ('researcher', 'research@example.com', 10, 'active');

INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Migration Alpha', 'Main DB migration', 1, 50000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Beta Release', 'Feature deployment', 2, 75000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Internal Portal', 'Employee portal overhaul', 3, 30000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Sales Dashboard', 'Real-time sales metrics', 4, 45000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Support Ticketing', 'New ticket system', 5, 20000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Finance Reporting', 'End of year reports', 6, 55000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Supply Chain Ops', 'Ops optimization', 7, 65000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Compliance Review', 'Legal audit', 8, 40000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Network Upgrade', 'Server infrastructure', 9, 80000.00);
INSERT INTO projects (title, description, owner_id, budget_allocated) VALUES ('Innovation Lab', 'R&D initiatives', 10, 100000.00);