DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES profiles(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name) VALUES ('Engineering'), ('Design'), ('Product'), ('Marketing'), ('Sales'), ('HR'), ('Finance'), ('Operations'), ('Customer Success'), ('Legal');

INSERT INTO profiles (username, email, bio) VALUES ('alice_dev', 'alice@example.com', 'Senior Developer'), ('bob_dsgn', 'bob@example.com', 'Lead Designer'), ('charlie_pm', 'charlie@example.com', 'Product Manager');

INSERT INTO projects (department_id, title, budget, start_date) VALUES (1, 'Cloud Migration', 50000.00, '2023-01-01'), (2, 'Brand Refresh', 15000.00, '2023-02-15');

INSERT INTO project_members (project_id, profile_id, role_type) VALUES (1, 1, 'Lead'), (2, 2, 'Contributor');

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Database Schema Design', 3), (1, 1, 'API Implementation', 2), (2, 2, 'Logo Mockups', 1);

CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;

ALTER TABLE profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE profiles ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

-- Dummy updates to simulate complex activity
UPDATE profiles SET bio = 'Updated bio' WHERE id = 1;
UPDATE projects SET budget = budget + 1000 WHERE id = 1;
UPDATE project_tasks SET status = 'in_progress' WHERE id = 1;

-- Extensive Insert block to fill lines
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Testing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Initial Sketches', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Style Guide', 2);

-- Final structural extensions
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN description_extra TEXT;

-- Verify state
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM profiles;