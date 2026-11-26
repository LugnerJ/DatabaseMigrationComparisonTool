DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_resources;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status_code VARCHAR(50) DEFAULT 'PLANNING',
    manager_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(1000) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    target_date DATE,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255) NOT NULL,
    resource_type VARCHAR(100),
    cost_per_unit INTEGER,
    availability_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_rating INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_list TEXT;

INSERT INTO users_system (username, email, phone_number, department) VALUES ('admin_user', 'admin@org.com', '555-0101', 'IT');
INSERT INTO users_system (username, email, phone_number, department) VALUES ('manager_a', 'mgr_a@org.com', '555-0102', 'Engineering');
INSERT INTO projects (project_name, budget, start_date, status_code, internal_code) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'ACTIVE', 'PRJ-001');
INSERT INTO projects (project_name, budget, start_date, status_code, internal_code) VALUES ('Beta Project', 75000.00, '2023-02-01', 'PLANNING', 'PRJ-002');
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Setup Database', 'Perform full migration setup', 10, 40);
INSERT INTO project_tasks (project_id, task_name, description, priority, estimated_hours) VALUES (1, 'Write Documentation', 'Write initial manuals', 5, 20);
INSERT INTO project_milestones (project_id, milestone_name, target_date, completion_percentage) VALUES (1, 'Kickoff', '2023-01-15', 100);
INSERT INTO project_milestones (project_id, milestone_name, target_date, completion_percentage) VALUES (1, 'Alpha Phase', '2023-06-01', 50);
INSERT INTO project_resources (resource_name, resource_type, cost_per_unit, availability_status) VALUES ('Server Node 1', 'Hardware', 500, 'AVAILABLE');
INSERT INTO project_resources (resource_name, resource_type, cost_per_unit, availability_status) VALUES ('Developer Laptop', 'Equipment', 2000, 'ASSIGNED');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS review_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS assigned_to_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE project_resources ADD COLUMN IF NOT EXISTS vendor_name VARCHAR(255);
ALTER TABLE project_resources ADD COLUMN IF NOT EXISTS purchase_order_number VARCHAR(100);
ALTER TABLE project_resources ADD COLUMN IF NOT EXISTS maintenance_contract_active BOOLEAN DEFAULT TRUE;

ALTER TABLE users_system ALTER COLUMN username TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(2000);
ALTER TABLE project_milestones ALTER COLUMN milestone_name TYPE VARCHAR(500);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_milestones TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;