DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    bio TEXT,
    date_joined DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    task_body TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SAL-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Support', 'SUP-001');

INSERT INTO users_profiles (username, email, dept_id, bio) VALUES ('alice_dev', 'alice@company.com', 1, 'Senior Developer');
INSERT INTO users_profiles (username, email, dept_id, bio) VALUES ('bob_mgr', 'bob@company.com', 1, 'Technical Manager');
INSERT INTO users_profiles (username, email, dept_id, bio) VALUES ('charlie_sales', 'charlie@company.com', 4, 'Sales Associate');

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Migration Project', 50000.00, 2);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Internal Tooling', 25000.00, 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup Database', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Write Schema', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (2, 1, 'Build UI', 2);

GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON users_profiles TO guest_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;

ALTER TABLE departments ALTER COLUMN dept_name SET STORAGE EXTENDED;
ALTER TABLE users_profiles ALTER COLUMN bio SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN description SET STORAGE EXTENDED;
ALTER TABLE project_tasks ALTER COLUMN task_body SET STORAGE EXTENDED;

CREATE INDEX idx_user_dept ON users_profiles(dept_id);
CREATE INDEX idx_project_mgr ON projects(manager_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_code ON departments(dept_code);

GRANT USAGE ON SCHEMA public TO guest_user;
GRANT USAGE ON SCHEMA public TO developer_role;
GRANT USAGE ON SCHEMA public TO manager_role;

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 1, 'Lead Developer');

UPDATE users_profiles SET account_status = 'active' WHERE user_id = 1;
UPDATE users_profiles SET account_status = 'active' WHERE user_id = 2;
UPDATE users_profiles SET account_status = 'active' WHERE user_id = 3;

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255)[];
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);

COMMENT ON TABLE projects IS 'Stores main project information';
COMMENT ON TABLE project_tasks IS 'Tracks all tasks associated with projects';
COMMENT ON COLUMN users_profiles.username IS 'Primary identifier for user';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

COMMIT;