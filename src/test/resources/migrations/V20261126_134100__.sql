DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    department_id INT REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    owner_id INT REFERENCES user_profiles(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES user_profiles(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    tags TEXT[]
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building C', 150000.00);

INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@corp.com', 'Alice', 'Smith', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('bwayne', 'bwayne@corp.com', 'Bruce', 'Wayne', 2);

INSERT INTO projects (title, description, owner_id, status) VALUES ('Database Migration', 'Migrate to Postgres 16', 1, 'in-progress');
INSERT INTO projects (title, description, owner_id, status) VALUES ('Security Audit', 'Review all roles', 1, 'planned');
INSERT INTO projects (title, description, owner_id, status) VALUES ('Marketing Campaign', 'Q4 Strategy', 3, 'planned');

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, tags) VALUES (1, 'Schema Design', 1, 20, ARRAY['db', 'sql']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, tags) VALUES (1, 'User migration', 2, 15, ARRAY['security', 'users']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, tags) VALUES (2, 'Role Cleanup', 1, 10, ARRAY['security', 'admin']);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, tags) VALUES (3, 'Ads setup', 3, 40, ARRAY['marketing', 'social']);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN version_code INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 5;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;

CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_user_profiles_email ON user_profiles(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);

COMMENT ON TABLE projects IS 'Main tracking table for project deliverables';
COMMENT ON COLUMN projects.status IS 'Status could be planned, in-progress, or finished';
COMMENT ON COLUMN user_profiles.is_admin IS 'True if user has elevated system privileges';
COMMENT ON TABLE departments IS 'Company organizational units';
COMMENT ON COLUMN departments.budget IS 'Annual allocation in USD';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Auditor');

UPDATE projects SET status = 'in-progress' WHERE id = 1;
UPDATE user_profiles SET is_admin = TRUE WHERE username = 'jdoe';
UPDATE departments SET contact_email = 'hr@corp.com' WHERE name = 'Human Resources';
UPDATE project_tasks SET completed = TRUE WHERE id = 1;

VACUUM ANALYZE projects;
VACUUM ANALYZE user_profiles;
VACUUM ANALYZE departments;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_members