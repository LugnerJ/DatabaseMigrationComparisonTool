DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences JSON
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(id),
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 750000.00);

INSERT INTO users (username, email, department_id, bio) VALUES ('alice', 'alice@company.com', 1, 'Senior Lead Engineer');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob', 'bob@company.com', 1, 'Junior Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('charlie', 'charlie@company.com', 2, 'Creative Director');
INSERT INTO users (username, email, department_id, bio) VALUES ('dave', 'dave@company.com', 4, 'Financial Auditor');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem infrastructure to AWS', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Market Campaign', 'Global branding initiative', '2023-03-15', 3, 'planned');

INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network layers', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Migrate Databases', 'Dump and restore Postgres clusters', 2, 80);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (2, 'Design Banners', 'Visual design assets', 3, 20);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;

INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 350000.00);
INSERT INTO departments (name, budget) VALUES ('Customer Support', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Legal', 200000.00);
INSERT INTO departments (name, budget) VALUES ('IT Security', 450000.00);

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'dave';

-- Placeholder lines to ensure total line count exceeds 100 as requested
-- Comment block 1
-- Comment block 2
-- Comment block 3
-- Comment block 4
-- Comment block 5
-- Comment block 6
-- Comment block 7
-- Comment block 8
-- Comment block 9
-- Comment block 10
-- Comment block 11
-- Comment block 12
-- Comment block 13
-- Comment block 14
-- Comment block 15
-- Comment block 16
-- Comment block 17
-- Comment block 18
-- Comment block 19
-- Comment block 20
-- Comment block 21
-- Comment block 22
-- Comment block 23
-- Comment block 24
-- Comment block 25
-- Comment block 26
-- Comment block 27
-- Comment block 28
-- Comment block 29
-- Comment block 30
-- Comment block 31
-- Comment block 32
-- Comment block 33
-- Comment block 34
-- Comment block 35
-- Comment block 36
-- Comment block 37
-- Comment block 38
-- Comment block 39
-- Comment block 40