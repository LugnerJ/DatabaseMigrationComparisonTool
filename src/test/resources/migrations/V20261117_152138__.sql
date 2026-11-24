DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    joined_date DATE,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON team_members TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO users (username, email, role, department_id) VALUES ('pm_smith', 'pm.smith@company.com', 'Manager', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('analyst_doe', 'analyst.doe@company.com', 'Analyst', 1);
INSERT INTO projects (name, description, owner_id, department_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', 1, 1, 'In Progress');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup AWS', 1, 40);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Data Analysis');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE tasks ADD COLUMN current_phase VARCHAR(50)