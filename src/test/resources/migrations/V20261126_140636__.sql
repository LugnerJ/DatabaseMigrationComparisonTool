DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS dev_team_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER NOT NULL,
    description TEXT
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_id INTEGER REFERENCES roles(role_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO dev_team_user;
GRANT SELECT ON projects TO dev_team_user;
GRANT SELECT, INSERT ON task_comments TO dev_team_user;
GRANT SELECT ON project_tasks TO dev_team_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE roles ADD COLUMN permissions_json TEXT;
ALTER TABLE roles ADD COLUMN is_system_role BOOLEAN;
ALTER TABLE roles ADD COLUMN version_number INTEGER;

INSERT INTO roles (role_name, access_level, description, is_system_role, version_number) VALUES ('Admin', 99, 'Super User', TRUE, 1);
INSERT INTO roles (role_name, access_level, description, is_system_role, version_number) VALUES ('Manager', 50, 'Project Manager', FALSE, 1);
INSERT INTO roles (role_name, access_level, description, is_system_role, version_number) VALUES ('Developer', 10, 'Development Team', FALSE, 1);

INSERT INTO departments (department_name, budget, location, is_operational) VALUES ('Engineering', 500000.00, 'Building A', TRUE);
INSERT INTO departments (department_name, budget, location, is_operational) VALUES ('Marketing', 250000.00, 'Building B', TRUE);
INSERT INTO departments (department_name, budget, location, is_operational) VALUES ('Human Resources', 100000.00, 'Building C', TRUE);

INSERT INTO users (username, email, is_active) VALUES ('admin_user', 'admin@corp.com', TRUE);
INSERT INTO users (username, email, is_active) VALUES ('pm_user', 'pm@corp.com', TRUE);
INSERT INTO users (username, email, is_active) VALUES ('dev_user', 'dev@corp.com', TRUE);

INSERT INTO projects (project_code, project_name, status, priority_level) VALUES ('PRJ-001', 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (project_code, project_name, status, priority_level) VALUES ('PRJ-002', 'Data Analytics', 'PLANNED', 2);
INSERT INTO projects (project_code, project_name, status, priority_level) VALUES ('PRJ-003', 'Security Audit', 'ON_HOLD', 3);

INSERT INTO project_tasks (task_title, priority, is_blocked) VALUES ('Setup VPC', 1, FALSE);
INSERT INTO project_tasks (task_title, priority, is_blocked) VALUES ('Configure Load Balancer', 2, TRUE);
INSERT INTO project_tasks (task_title, priority, is_blocked) VALUES ('Final Deployment', 1, FALSE);

INSERT INTO task_comments (comment_body) VALUES ('Started setup');
INSERT INTO task_comments (comment_body) VALUES ('Waiting for approval');
INSERT INTO task_comments (comment_body) VALUES ('Ready for deployment');

UPDATE users SET bio = 'System Admin' WHERE username = 'admin_user';
UPDATE users SET bio = 'Project Lead' WHERE username = 'pm_user';
UPDATE users SET bio = 'Senior Dev' WHERE username = 'dev_user';

UPDATE projects SET internal_notes = 'High priority migration' WHERE project_code = 'PRJ-001';
UPDATE projects SET internal_notes = 'Requires new servers' WHERE project_code = 'PRJ-002';
UPDATE projects SET internal_notes = 'Mandatory compliance' WHERE project_code = 'PRJ-003';