DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_lead', 'lead@corp.com', 'lead');
INSERT INTO projects (name, owner_id, status) VALUES ('Cloud Migration', 2, 'In Progress');
INSERT INTO projects (name, owner_id, status) VALUES ('Internal Audit', 1, 'Planned');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Infrastructure Setup', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Review Records', 20);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Manager');
INSERT INTO project_assignments (task_id, assigned_user_id, notes) VALUES (1, 2, 'Setup environment');
INSERT INTO project_assignments (task_id, assigned_user_id, notes) VALUES (2, 2, 'Migrate SQL data');
INSERT INTO project_assignments (task_id, assigned_user_id, notes) VALUES (3, 1, 'Compliance check');
ALTER TABLE departments ADD COLUMN internal_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_major INTEGER;
ALTER TABLE projects ADD COLUMN version_minor INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
INSERT INTO departments (name, code, budget, internal_id, region) VALUES ('Sales', 'SLS', 300000.00, 101, 'North');
INSERT INTO departments (name, code, budget, internal_id, region) VALUES ('Support', 'SPT', 150000.00, 102, 'South');
INSERT INTO users (username, email, role, phone_number, office_location) VALUES ('sales_rep', 'sales@corp.com', 'rep', '555-0101', 'Floor 1');
INSERT INTO users (username, email, role, phone_number, office_location) VALUES ('support_tech', 'tech@corp.com', 'tech', '555-0102', 'Floor 2');
INSERT INTO projects (name, owner_id, status, version_major, version_minor) VALUES ('Website Redesign', 2, 'Planning', 1, 0);
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_level, difficulty_score) VALUES (3, 'UI Mockups', 25, 'High', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_level, difficulty_score) VALUES (3, 'CSS Framework', 50, 'Medium', 7);
INSERT INTO project_members (project_id, user_id, role, hours_allocated, supervisor_id) VALUES (3, 3, 'Designer', 40, 2);
INSERT INTO project_assignments (task_id, assigned_user_id, notes) VALUES (4, 3, 'Create wireframes');
INSERT INTO project_assignments (task_id, assigned_user_id, notes) VALUES (5, 3, 'Setup Tailwind');
UPDATE departments SET budget = 600000.00 WHERE code = 'ENG';
UPDATE users SET is_admin = TRUE WHERE username = 'admin';
UPDATE project_tasks SET completed = TRUE WHERE id = 1;
UPDATE projects SET status = 'Completed' WHERE name = 'Cloud Migration';
UPDATE project_members SET role = 'Lead Designer' WHERE user_id = 3;
UPDATE project_assignments SET notes = 'Completed on time' WHERE id = 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
UPDATE departments SET manager_name = 'Alice Smith' WHERE code = 'ENG';
UPDATE departments SET manager_name = 'Bob Jones' WHERE code = 'HR';
UPDATE departments SET manager_name = 'Charlie Brown' WHERE code = 'MKT';
UPDATE users SET bio = 'Systems Architect' WHERE username = 'dev_lead';
UPDATE users SET bio = 'Sales Executive' WHERE username = 'sales_rep';
UPDATE projects SET is_public = TRUE WHERE name = 'Website Redesign';
INSERT INTO project_tasks (project_id, title, estimated_hours, priority_level, difficulty_score, tags) VALUES (3, 'API Integration', 60, 'Critical', 9, 'Backend,API');
INSERT INTO project_members (project_id, user_id, role, hours_allocated, supervisor_id) VALUES (1, 4, 'Support', 20, 2);
UPDATE project_tasks SET tags = 'Design,UI' WHERE id = 4;
UPDATE project_tasks SET tags = 'Code,Frontend' WHERE id = 5;
UPDATE project_tasks SET tags = 'Backend,Integration' WHERE id = 6;
UPDATE projects SET description = 'Main corporate website upgrade' WHERE name = 'Website Redesign';
UPDATE projects SET description = 'Standard internal audit procedure' WHERE name = 'Internal Audit';
UPDATE projects SET description = 'Move all local servers to AWS' WHERE name = 'Cloud Migration';
UPDATE project_assignments SET notes = 'Urgent requirement' WHERE id = 6;
COMMIT;