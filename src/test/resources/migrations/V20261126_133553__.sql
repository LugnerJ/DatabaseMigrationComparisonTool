DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    location VARCHAR(255),
    tags TEXT[],
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50),
    last_login TIMESTAMP,
    department_id INTEGER REFERENCES departments(id),
    account_enabled BOOLEAN DEFAULT TRUE,
    preferences TEXT
);

CREATE TABLE user_projects (
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50),
    assigned_user_id INTEGER REFERENCES users(id),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    resource_type VARCHAR(50),
    allocated_quantity INTEGER,
    effective_date DATE,
    termination_date DATE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON user_projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_project_department ON projects(department_id);
CREATE INDEX idx_user_department ON users(department_id);
CREATE INDEX idx_task_assigned_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_department_code ON departments(code);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE user_projects ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;

INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Smith');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Marketing', 'MKT', 250000.00, 'Bob Jones');
INSERT INTO users (username, email, first_name, last_name, role) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 'Developer');
INSERT INTO projects (name, department_id, status, budget_allocated) VALUES ('Migration Alpha', 1, 'In Progress', 100000.00);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB', 'Open', 10);