DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    location VARCHAR(100),
    manager_name VARCHAR(100)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    full_name VARCHAR(255),
    bio TEXT,
    birth_date DATE,
    phone_number VARCHAR(20),
    address VARCHAR(500),
    emergency_contact VARCHAR(255),
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(id),
    progress INTEGER DEFAULT 0,
    task_type VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 100000.00, 'Building B');
INSERT INTO users (username, email, department_id, is_admin) VALUES ('admin_user', 'admin@corp.com', 1, TRUE);
INSERT INTO users (username, email, department_id) VALUES ('dev_one', 'dev1@corp.com', 1);
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (1, 'Admin Chief', 'Main System Administrator');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (2, 'Developer Prime', 'Backend Lead');
INSERT INTO projects (title, description, start_date, department_id, budget_allocated) VALUES ('Migration Project', 'System database migration', '2023-01-01', 1, 50000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, progress) VALUES (1, 'Schema Design', 2, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_user_id, progress) VALUES (1, 'Data Import', 1, 50);
INSERT INTO project_assignments (user_id, project_id, role_description) VALUES (2, 1, 'Lead Architect');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;

COMMENT ON TABLE departments IS 'Stores organizational departments';
COMMENT ON TABLE users IS 'Master user registry';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks linked to projects';
COMMENT ON TABLE user_profiles IS 'Detailed demographic info';

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_department ON projects(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_dept_code ON departments(code);

INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('mkt_lead', 'mkt@corp.com', 3);
INSERT INTO projects (title, start_date, department_id) VALUES ('Q4 Campaign', '2023-10-01', 3);
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Design Assets');
INSERT INTO project_assignments (user_id, project_id, role_description) VALUES (3, 2, 'Coordinator');

UPDATE users SET status = 'active' WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE title = 'Migration Project';
UPDATE project_tasks SET progress = 75 WHERE task_name = 'Data Import';
UPDATE departments SET manager_name = 'John Doe' WHERE code = 'ENG';
UPDATE user_profiles SET bio = 'Updating my bio for the system' WHERE user_id = 1;
UPDATE projects SET priority = 2 WHERE title = 'Q4 Campaign';
UPDATE project_tasks SET task_type = 'Technical' WHERE task_name = 'Schema Design';
UPDATE users SET failed_attempts = 0 WHERE username = 'dev_one';
UPDATE departments SET budget = budget + 10000 WHERE code = 'MKT';
UPDATE project_assignments SET hours_allocated = 40 WHERE id = 1;