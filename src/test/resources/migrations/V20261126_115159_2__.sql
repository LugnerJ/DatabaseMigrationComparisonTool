DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    salary INTEGER,
    hired_date DATE,
    is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    hours_estimated INTEGER,
    task_priority VARCHAR(20) DEFAULT 'medium',
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_name VARCHAR(100),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    joined_at DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_weight INTEGER;
ALTER TABLE project_milestones ADD COLUMN expected_outcome TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_id VARCHAR(50);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, role) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 'Dev');
INSERT INTO projects (name, status, budget_allocated) VALUES ('Migration Alpha', 'active', 100000);
INSERT INTO project_milestones (project_id, title) VALUES (1, 'Database Schema Setup');
INSERT INTO project_tasks (milestone_id, task_name) VALUES (1, 'Define Tables');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial migration setup complete');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Architect');

INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO employees (department_id, first_name, last_name, email, role) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 'Lead');
INSERT INTO projects (name, status, budget_allocated) VALUES ('Brand Refresh', 'planning', 50000);
INSERT INTO project_milestones (project_id, title) VALUES (2, 'Logo Design');
INSERT INTO project_tasks (milestone_id, task_name) VALUES (2, 'Concept sketches');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for client approval');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 2, 'Designer');

INSERT INTO employees (department_id, first_name, last_name, email, role) VALUES (1, 'Mike', 'Ross', 'mross@corp.com', 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, role) VALUES (3, 'Rachel', 'Zane', 'rzane@corp.com', 'Analyst');
INSERT INTO projects (name, status, budget_allocated) VALUES ('Q3 Analytics', 'active', 75000);
INSERT INTO project_milestones (project_id, title) VALUES (3, 'Report Generation');
INSERT INTO project_tasks (milestone_id, task_name) VALUES (3, 'Query Optimization');
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Performance seems stable');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (3, 3, 'QA');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (3, 4, 'Consultant');