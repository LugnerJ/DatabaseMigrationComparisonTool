DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    role_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    priority_score INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    tag_category VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, manager_name, budget, location_code) VALUES ('Engineering', 'Alice Smith', 500000.00, 'ENG-01');
INSERT INTO departments (name, manager_name, budget, location_code) VALUES ('Design', 'Bob Jones', 250000.00, 'DSN-01');
INSERT INTO departments (name, manager_name, budget, location_code) VALUES ('Marketing', 'Charlie Day', 300000.00, 'MKT-01');

INSERT INTO users (username, email, password_hash, department_id, role_level) VALUES ('admin_user', 'admin@corp.com', 'hashed_val_1', 1, 10);
INSERT INTO users (username, email, password_hash, department_id, role_level) VALUES ('dev_one', 'dev1@corp.com', 'hashed_val_2', 1, 1);
INSERT INTO users (username, email, password_hash, department_id, role_level) VALUES ('designer_one', 'des1@corp.com', 'hashed_val_3', 2, 1);

INSERT INTO projects (title, description, owner_id, priority_score) VALUES ('Alpha', 'Core infrastructure', 1, 10);
INSERT INTO projects (title, description, owner_id, priority_score) VALUES ('Beta', 'UI overhaul', 1, 8);

INSERT INTO project_tasks (project_id, task_name, assigned_to, difficulty_level) VALUES (1, 'Database Migration', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, difficulty_level) VALUES (2, 'Style Guide', 3, 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial commit');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Drafting new colors');

INSERT INTO project_assignments (project_id, user_id, role_in_project, is_lead) VALUES (1, 2, 'Developer', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_in_project, is_lead) VALUES (2, 3, 'Designer', TRUE);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_minutes INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE departments ADD COLUMN expense_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN team_size INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN was_edited BOOLEAN DEFAULT FALSE;