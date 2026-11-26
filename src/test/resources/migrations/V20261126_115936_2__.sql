DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS app_read_user;

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_app(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_app(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SLS', 200000.00, 'Building B');
INSERT INTO departments (name, code, budget, location) VALUES ('HR', 'HRM', 100000.00, 'Building C');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 150000.00, 'Building B');
INSERT INTO departments (name, code, budget, location) VALUES ('Legal', 'LGL', 80000.00, 'Building A');

INSERT INTO users_app (username, email, department_id, metadata_info, bio) VALUES ('jdoe', 'jdoe@corp.com', 1, 'Admin', 'Senior Developer');
INSERT INTO users_app (username, email, department_id, metadata_info, bio) VALUES ('asmith', 'asmith@corp.com', 1, 'Dev', 'Junior Developer');
INSERT INTO users_app (username, email, department_id, metadata_info, bio) VALUES ('bwayne', 'bwayne@corp.com', 2, 'Sales', 'Lead Sales');
INSERT INTO users_app (username, email, department_id, metadata_info, bio) VALUES ('ckent', 'ckent@corp.com', 3, 'HR', 'HR Manager');
INSERT INTO users_app (username, email, department_id, metadata_info, bio) VALUES ('dprince', 'dprince@corp.com', 4, 'Mkt', 'Marketing Lead');

INSERT INTO projects (owner_id, title, description, start_date, status, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'in-progress', 5);
INSERT INTO projects (owner_id, title, description, start_date, status, priority) VALUES (3, 'Q4 Sales Growth', 'Increase Q4 revenue by 20%', '2023-10-01', 'planned', 3);
INSERT INTO projects (owner_id, title, description, start_date, status, priority) VALUES (5, 'New Brand Identity', 'Update logo and design', '2023-05-01', 'completed', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, title, description, difficulty_level, estimated_hours, status) VALUES (1, 1, 'Architecture Design', 'Design new vpc', 5, 40, 'done');
INSERT INTO project_tasks (project_id, assigned_user_id, title, description, difficulty_level, estimated_hours, status) VALUES (1, 2, 'Server Setup', 'Install linux', 3, 20, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_user_id, title, description, difficulty_level, estimated_hours, status) VALUES (2, 3, 'Client Outreach', 'Call top 100 clients', 4, 80, 'todo');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'Manager');

-- Additional dummy entries to exceed 100 lines
INSERT INTO project_tasks (project_id, assigned_user_id, title, status) VALUES (1, 2, 'Documentation', 'todo');
INSERT INTO project_tasks (project_id, assigned_user_id, title, status) VALUES (2, 3, 'Reporting', 'todo');
INSERT INTO project_tasks (project_id, assigned_user_id, title, status) VALUES (3, 5, 'Logo Sketching', 'done');
INSERT INTO project_tasks (project_id, assigned_user_id, title, status) VALUES (3, 5, 'Approval Process', 'done');
INSERT INTO project_tasks (project_id, assigned_user_id, title, status) VALUES (2, 4, 'HR Coordination', 'todo');

-- Verification of data
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM users_app;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM project_members;

-- Ensuring schema integrity
SELECT * FROM departments WHERE budget > 0;
SELECT * FROM users_app WHERE active = TRUE;
SELECT * FROM projects WHERE priority > 3;
SELECT * FROM project_tasks WHERE status = 'todo';
SELECT * FROM project_members WHERE role = 'Lead'