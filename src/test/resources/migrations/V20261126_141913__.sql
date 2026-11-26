DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS security_clearance;
DROP TABLE IF EXISTS organization_structure;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS document_metadata;
DROP TABLE IF EXISTS workflow_states;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS dev_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    target_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users_profiles(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    target_id INTEGER,
    performed_by VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE security_clearance (
    clearance_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    clearance_level VARCHAR(20),
    granted_date DATE
);

CREATE TABLE organization_structure (
    node_id SERIAL PRIMARY KEY,
    parent_node_id INTEGER,
    node_name VARCHAR(100),
    node_level INTEGER
);

CREATE TABLE resource_allocation (
    allocation_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_name VARCHAR(100),
    quantity INTEGER
);

CREATE TABLE document_metadata (
    doc_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    file_path VARCHAR(500),
    file_size_kb INTEGER,
    uploaded_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE workflow_states (
    state_id SERIAL PRIMARY KEY,
    state_name VARCHAR(50),
    next_state_id INTEGER,
    description TEXT
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_title VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_milestones TO manager_role;
GRANT SELECT, INSERT ON task_comments TO analyst_role;
GRANT manager_role TO dev_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE security_clearance ADD COLUMN expiry_date DATE;
ALTER TABLE organization_structure ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE resource_allocation ADD COLUMN cost_per_unit NUMERIC(10,2);
ALTER TABLE document_metadata ADD COLUMN hash_checksum VARCHAR(64);
ALTER TABLE workflow_states ADD COLUMN requires_approval BOOLEAN DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

INSERT INTO departments (name, budget, internal_code) VALUES ('Engineering', 500000.00, 'ENG01');
INSERT INTO departments (name, budget, internal_code) VALUES ('Sales', 200000.00, 'SAL01');
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 1);
INSERT INTO projects (title, description, start_date, end_date, priority_score) VALUES ('Migration Project', 'Database migration', '2023-01-01', '2024-12-31', 10);
INSERT INTO project_milestones (project_id, milestone_name, target_date) VALUES (1, 'Initial Schema', '2023-06-01');
INSERT INTO project_tasks (milestone_id, task_name, priority, assigned_user_id, estimated_hours) VALUES (1, 'Create Tables', 1, 1, 40);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started migration work', 1);
INSERT INTO audit_log (action_type, table_name, target_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO security_clearance (user_id, clearance_level, granted_date) VALUES (1, 'SECRET', '2023-01-01');
INSERT INTO organization_structure (parent_node_id, node_name, node_level) VALUES (NULL, 'Executive Board', 0);
INSERT INTO resource_allocation (project_id, resource_name, quantity, cost_per_unit) VALUES (1, 'Server Rack', 2, 500.00);
INSERT INTO document_metadata (project_id, file_path, file_size_kb, hash_checksum) VALUES (1, '/docs/plan.pdf', 1024, 'abc123xyz');
INSERT INTO workflow_states (state_name, next_state_id, description) VALUES ('Draft', 2, 'Work in progress');
INSERT INTO department_staff (department_id, user_id, role_title, start_date) VALUES (1, 1, 'Lead Engineer', '2022-01-01');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 1, 160);