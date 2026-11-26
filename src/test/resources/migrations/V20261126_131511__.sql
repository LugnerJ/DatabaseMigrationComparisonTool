DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    location_city VARCHAR(100),
    established_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    role_type VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE,
    role_description TEXT,
    weekly_hours INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    estimated_days INTEGER,
    assigned_user_id INTEGER REFERENCES users(id),
    progress_percentage INTEGER DEFAULT 0,
    deadline TIMESTAMP WITH TIME ZONE,
    task_notes TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    verification_code VARCHAR(20),
    comments TEXT,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO manager_user;
GRANT SELECT ON departments, users TO manager_user;

INSERT INTO departments (name, code, location_city, budget) VALUES ('Engineering', 'ENG', 'Berlin', 5000000.00);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Marketing', 'MKT', 'London', 2500000.00);
INSERT INTO departments (name, code, location_city, budget) VALUES ('HR', 'HRD', 'Paris', 1000000.00);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Finance', 'FIN', 'Zurich', 3000000.00);
INSERT INTO departments (name, code, location_city, budget) VALUES ('Operations', 'OPS', 'Rome', 2000000.00);

INSERT INTO users (username, email, full_name, department_id) VALUES ('alice', 'alice@company.com', 'Alice Smith', 1);
INSERT INTO users (username, email, full_name, department_id) VALUES ('bob', 'bob@company.com', 'Bob Jones', 2);
INSERT INTO users (username, email, full_name, department_id) VALUES ('charlie', 'charlie@company.com', 'Charlie Brown', 1);
INSERT INTO users (username, email, full_name, department_id) VALUES ('dave', 'dave@company.com', 'Dave Wilson', 3);
INSERT INTO users (username, email, full_name, department_id) VALUES ('eve', 'eve@company.com', 'Eve Davis', 4);

INSERT INTO projects (title, description, priority, manager_id) VALUES ('Cloud Migration', 'Move servers to cloud', 1, 1);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Q3 Campaign', 'Global marketing push', 2, 2);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('New Hire Portal', 'Self service for HR', 3, 4);

INSERT INTO project_tasks (project_id, task_name, estimated_days, assigned_user_id) VALUES (1, 'Database Schema', 5, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_days, assigned_user_id) VALUES (1, 'API Development', 10, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_days, assigned_user_id) VALUES (2, 'Ad Creative', 3, 2);

INSERT INTO project_members (project_id, user_id, weekly_hours) VALUES (1, 1, 40);
INSERT INTO project_members (project_id, user_id, weekly_hours) VALUES (1, 3, 40);
INSERT INTO project_members (project_id, user_id, weekly_hours) VALUES (2, 2, 20);

INSERT INTO project_assignments (task_id, user_id, comments) VALUES (1, 3, 'Initial setup');
INSERT INTO project_assignments (task_id, user_id, comments) VALUES (2, 1, 'Core modules');
INSERT INTO project_assignments (task_id, user_id, comments) VALUES (3, 2, 'Design work');

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_tier INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;

UPDATE projects SET category = 'Infrastructure' WHERE title = 'Cloud Migration';
UPDATE projects SET category = 'Marketing' WHERE title = 'Q3 Campaign';
UPDATE projects SET category = 'Operations' WHERE title = 'New Hire Portal';

UPDATE project_tasks SET priority_level = 'High' WHERE task_name = 'Database Schema';
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_name = 'API Development';
UPDATE project_tasks SET priority_level = 'Low' WHERE task_name = 'Ad Creative';

UPDATE project_members SET security_clearance = 5 WHERE user_id = 1;
UPDATE project_members SET security_clearance = 3 WHERE user_id = 3;
UPDATE project_members SET security_clearance = 1 WHERE user_id = 2;

UPDATE project_assignments SET priority_rank = 1 WHERE task_id = 1;
UPDATE project_assignments SET priority_rank = 2 WHERE task_id = 2;
UPDATE project_assignments SET priority_rank = 3 WHERE task_id = 3;

UPDATE users SET phone_number = '+49123456789' WHERE username = 'alice';
UPDATE users SET phone_number = '+44123456789' WHERE username = 'bob';

UPDATE departments SET internal_tier = 1 WHERE code = 'ENG';
UPDATE departments SET internal_tier = 2 WHERE code = 'MKT';
UPDATE departments SET internal_tier = 3 WHERE code = 'HRD';

UPDATE projects SET version_code = 2 WHERE title = 'Cloud Migration';

INSERT INTO projects (title, description, priority, manager_id, category) VALUES ('Security Audit', 'System wide scan', 1, 1, 'Security');
INSERT INTO project_tasks (project_id, task_name, estimated_days, assigned_user_id, priority_level) VALUES (4, 'Firewall Check', 2, 3, 'High');
INSERT INTO project_members (project_id, user_id, weekly_hours, security_clearance) VALUES (4, 3, 20, 5);