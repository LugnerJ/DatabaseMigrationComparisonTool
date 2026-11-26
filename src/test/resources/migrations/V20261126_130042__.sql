DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    role VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action VARCHAR(100),
    performed_by VARCHAR(50),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO users (username, email, department_id, role) VALUES ('alice', 'alice@example.com', 1, 'admin');
INSERT INTO users (username, email, department_id, role) VALUES ('bob', 'bob@example.com', 1, 'member');
INSERT INTO projects (title, owner_id, start_date, status) VALUES ('Database Migration', 1, '2023-01-01', 'in-progress');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Schema design', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data normalization', 2);
INSERT INTO audit_logs (action, performed_by) VALUES ('Database initialization', 'system');
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE users ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN name TO department_name;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(1000);
ALTER TABLE audit_logs ALTER COLUMN action TYPE VARCHAR(200);
INSERT INTO company_departments (department_name, budget, location) VALUES ('Sales', 150000.00, 'New York');
INSERT INTO users (username, email, role, is_verified) VALUES ('charlie', 'charlie@example.com', 'guest', TRUE);
INSERT INTO projects (title, status, priority_level) VALUES ('Q4 Cleanup', 'completed', 3);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Cleanup old tables', 1, 10);
INSERT INTO audit_logs (action, performed_by, severity_level) VALUES ('Table rename', 'admin', 'low');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE users ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN budget_limit SET DEFAULT 0.00;
ALTER TABLE company_departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 'info';
INSERT INTO company_departments (department_name, budget, location) VALUES ('HR', 80000.00, 'London');
INSERT INTO users (username, email, role, is_verified, phone_number) VALUES ('dave', 'dave@example.com', 'member', TRUE, '555-1234');
INSERT INTO projects (title, status, priority_level, budget_limit) VALUES ('Training', 'planned', 2, 5000.00);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, completed) VALUES (2, 'Prepare manuals', 2, 20, FALSE);
INSERT INTO audit_logs (action, performed_by, severity_level, ip_address) VALUES ('User creation', 'admin', 'medium', '127.0.0.1');
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_id INTEGER;
ALTER TABLE users ALTER COLUMN profile_picture_url SET DEFAULT 'default.jpg';
ALTER TABLE projects ALTER COLUMN project_lead SET DEFAULT 'Unassigned';
ALTER TABLE company_departments ALTER COLUMN region SET DEFAULT 'Global';
ALTER TABLE project_tasks ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE audit_logs ALTER COLUMN transaction_id SET DEFAULT 0;
INSERT INTO company_departments (department_name, budget, location, region) VALUES ('Support', 100000.00, 'Tokyo', 'APAC');
INSERT INTO users (username, email, role, is_verified, phone_number, profile_picture_url) VALUES ('eve', 'eve@example.com', 'admin', TRUE, '555-5678', 'eve.jpg');
INSERT INTO projects (title, status, priority_level, budget_limit, project_lead) VALUES ('Global Expansion', 'in-progress', 5, 1000000.00, 'Alice');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, completed, category) VALUES (3, 'Market analysis', 5, 100, FALSE, 'Research');
INSERT INTO audit_logs (action, performed_by, severity_level, ip_address, transaction_id) VALUES ('Project creation', 'alice', 'high', '192.168.1.1', 101)