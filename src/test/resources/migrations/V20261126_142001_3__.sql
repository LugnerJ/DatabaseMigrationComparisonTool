DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    full_name VARCHAR(255),
    bio TEXT,
    date_of_birth DATE,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(id),
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Berlin', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 350000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Paris', 400000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('david_sales', 'david@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('eve_ops', 'eve@company.com', 5);

INSERT INTO projects (name, start_date, end_date, manager_id, priority, status) VALUES ('Alpha System', '2024-01-01', '2024-06-01', 1, 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, manager_id, priority, status) VALUES ('Beta Campaign', '2024-02-01', '2024-08-01', 2, 2, 'Planning');
INSERT INTO projects (name, start_date, end_date, manager_id, priority, status) VALUES ('Gamma HR Tool', '2024-03-01', '2024-09-01', 3, 3, 'Draft');
INSERT INTO projects (name, start_date, end_date, manager_id, priority, status) VALUES ('Delta Sales DB', '2024-04-01', '2024-10-01', 4, 1, 'Backlog');
INSERT INTO projects (name, start_date, end_date, manager_id, priority, status) VALUES ('Epsilon Ops', '2024-05-01', '2024-11-01', 5, 2, 'In Progress');

INSERT INTO project_tasks (project_id, title, description, assigned_user_id, deadline, estimated_hours) VALUES (1, 'Setup DB', 'Initialize main cluster', 1, '2024-05-01 10:00:00+00', 40);
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, deadline, estimated_hours) VALUES (2, 'Ad Campaign', 'Design social media assets', 2, '2024-06-01 12:00:00+00', 120);
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, deadline, estimated_hours) VALUES (3, 'HR Training', 'Conduct employee sessions', 3, '2024-07-01 09:00:00+00', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, deadline, estimated_hours) VALUES (4, 'Lead Report', 'Analyze current sales pipeline', 4, '2024-08-01 17:00:00+00', 60);
INSERT INTO project_tasks (project_id, title, description, assigned_user_id, deadline, estimated_hours) VALUES (5, 'Ops Audit', 'Review facility maintenance logs', 5, '2024-09-01 15:00:00+00', 30);

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Marketing Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 3, 'HR Specialist');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 4, 'Sales Coordinator');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (5, 5, 'Ops Manager');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN parent_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];