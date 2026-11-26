DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    salary NUMERIC(15, 2),
    phone_number VARCHAR(20)
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    joined_date DATE,
    status VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    lead_user_id INTEGER REFERENCES users(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description TEXT,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO departments (name, code, manager_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO departments (name, code, manager_id) VALUES ('Human Resources', 'HR', 2);
INSERT INTO departments (name, code, manager_id) VALUES ('Marketing', 'MKT', 3);
INSERT INTO departments (name, code, manager_id) VALUES ('Sales', 'SLS', 4);
INSERT INTO departments (name, code, manager_id) VALUES ('Product', 'PRD', 5);

INSERT INTO users (username, email, password_hash, department_id, first_name, last_name, role) 
VALUES ('admin', 'admin@corp.com', 'hash1', 1, 'Super', 'Admin', 'admin');
INSERT INTO users (username, email, password_hash, department_id, first_name, last_name, role) 
VALUES ('john_doe', 'john@corp.com', 'hash2', 1, 'John', 'Doe', 'developer');
INSERT INTO users (username, email, password_hash, department_id, first_name, last_name, role) 
VALUES ('jane_smith', 'jane@corp.com', 'hash3', 2, 'Jane', 'Smith', 'manager');

INSERT INTO projects (project_name, description, start_date, budget, status) 
VALUES ('Apollo', 'Moon landing project', '2023-01-01', 5000000.00, 'in-progress');
INSERT INTO projects (project_name, description, start_date, budget, status) 
VALUES ('Zeus', 'Cloud migration', '2023-06-01', 1200000.00, 'planning');

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) 
VALUES (1, 'Requirement gathering', 2, 'completed', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, estimated_hours) 
VALUES (1, 'Database Schema Design', 2, 'in-progress', 80);

INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (1, 2, 'Requirements are finalized.');
INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (2, 2, 'Schema design is 50% complete.');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_department_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN budget_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;

CREATE INDEX idx_users_department ON users(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_user ON project_tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_departments_code ON departments(code);
CREATE INDEX idx_users_username ON users(username);

ALTER TABLE users ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE users ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;