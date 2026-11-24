DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS read_only_analyst;
DROP ROLE IF EXISTS project_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(20),
    last_login TIMESTAMP
);

CREATE TABLE employee_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    PRIMARY KEY (project_id, user_id)
);

CREATE ROLE read_only_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, project_milestones TO project_manager;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO users (username, email, role_type) VALUES ('jdoe', 'jdoe@corp.com', 'admin');
INSERT INTO users (username, email, role_type) VALUES ('asmith', 'asmith@corp.com', 'user');

INSERT INTO employee_profiles (user_id, first_name, last_name, hire_date, department_id, salary) 
VALUES (1, 'John', 'Doe', '2020-01-01', 1, 95000);
INSERT INTO employee_profiles (user_id, first_name, last_name, hire_date, department_id, salary) 
VALUES (2, 'Alice', 'Smith', '2021-05-15', 2, 72000);

INSERT INTO projects (project_code, name, start_date, manager_id, status) 
VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 1, 'Active');

INSERT INTO project_milestones (project_id, title, due_date) 
VALUES (1, 'Phase 1 Audit', '2023-06-01');

INSERT INTO tasks (project_id, milestone_id, title, priority) 
VALUES (1, 1, 'Analyze legacy DB', 1);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 2, 'Starting the analysis process.');

INSERT INTO project_assignments (project_id, user_id, assigned_role) 
VALUES (1, 2, 'Lead Developer');

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES users(id);
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN industry VARCHAR(100);