DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS service_account;

CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE ROLE service_account WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_of_department VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_metadata (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    phone_number VARCHAR(50),
    employment_date DATE,
    department_id INTEGER REFERENCES departments(id),
    rank_level INTEGER,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_metadata(id),
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_metadata(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_metadata(id),
    task_name VARCHAR(500),
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_type VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments, users_metadata, projects, project_members, project_tasks TO editor_role;
GRANT SELECT, INSERT ON project_tasks TO service_account;

INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Human Resources', 'HR', 'Charlie Brown', 100000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Finance', 'FIN', 'Diana Prince', 300000.00);
INSERT INTO departments (name, code, head_of_department, budget) VALUES ('Operations', 'OPS', 'Edward Norton', 400000.00);

INSERT INTO users_metadata (email, full_name, department_id, rank_level) VALUES ('dev1@company.com', 'Dev One', 1, 1);
INSERT INTO users_metadata (email, full_name, department_id, rank_level) VALUES ('dev2@company.com', 'Dev Two', 1, 2);
INSERT INTO users_metadata (email, full_name, department_id, rank_level) VALUES ('mkt1@company.com', 'Mkt One', 2, 1);
INSERT INTO users_metadata (email, full_name, department_id, rank_level) VALUES ('hr1@company.com', 'Hr One', 3, 1);
INSERT INTO users_metadata (email, full_name, department_id, rank_level) VALUES ('fin1@company.com', 'Fin One', 4, 1);

INSERT INTO projects (title, description, manager_id, department_id, priority_level, status) VALUES ('Cloud Migration', 'Migrate to AWS', 1, 1, 5, 'IN_PROGRESS');
INSERT INTO projects (title, description, manager_id, department_id, priority_level, status) VALUES ('Campaign Alpha', 'Social media ads', 3, 2, 3, 'PLANNED');
INSERT INTO projects (title, description, manager_id, department_id, priority_level, status) VALUES ('Payroll System', 'Automate payroll', 5, 4, 4, 'IN_PROGRESS');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Coordinator');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 5, 'Analyst');

INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score, task_type) VALUES (1, 1, 'Setup VPC', 8, 'Infrastructure');
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score, task_type) VALUES (1, 2, 'Setup Databases', 7, 'Infrastructure');
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score, task_type) VALUES (2, 3, 'Create Graphics', 5, 'Design');
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score, task_type) VALUES (3, 5, 'Review Logs', 3, 'Audit');
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score, task_type) VALUES (3, 5, 'Draft Report', 4, 'Documentation');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE users_metadata ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;