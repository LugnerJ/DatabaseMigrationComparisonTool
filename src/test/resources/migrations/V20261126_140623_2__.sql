DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    headquarters VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments (name, code, headquarters, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, headquarters, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);

INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('alice', 'alice@company.com', 'Alice', 'Smith', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bob', 'bob@company.com', 'Bob', 'Jones', 1);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('System Migration', 'Migrating DB to Postgres 16', '2023-10-01', 1);

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Initial Schema', '2023-10-15');

INSERT INTO project_tasks (milestone_id, title, status, estimated_hours) VALUES (1, 'Define Tables', 'in_progress', 40);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting the schema definition.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_title ON projects(title);
CREATE INDEX idx_departments_code ON departments(code);
CREATE INDEX idx_tasks_title ON project_tasks(title);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_project_assignments_role ON project_assignments(role_name);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_project_milestones_due_date ON project_milestones(due_date);
CREATE INDEX idx_project_tasks_estimated_hours ON project_tasks(estimated_hours);
CREATE INDEX idx_users_hire_date ON users(hire_date);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_project_assignments_date ON project_assignments(assigned_at);
CREATE INDEX idx_task_comments_date ON task_comments(created_at);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_users_is_admin ON users(is_admin);
CREATE INDEX idx_project_milestones_completed ON project_milestones(is_completed);
CREATE INDEX idx_departments_active ON departments(is_active);
CREATE INDEX idx_users_last_login ON users(last_login);
CREATE INDEX idx_projects_end_date ON projects(end_date);
CREATE INDEX idx_tasks_actual_hours ON project_tasks(actual_hours);
CREATE INDEX idx_task_comments_importance ON task_comments(importance_level);
CREATE INDEX idx_project_assignments_active ON project_assignments(is_active);