DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_sales', 'charlie@company.com', 3);

INSERT INTO projects (name, budget, start_date, manager_id, status) VALUES ('Database Migration', 50000.00, '2023-01-01', 1, 'active');
INSERT INTO projects (name, budget, start_date, manager_id, status) VALUES ('Q1 Campaign', 25000.00, '2023-02-01', 2, 'active');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Manager');

INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Schema Design', 'Define normalized tables', 1, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Data Migration', 'Execute migration scripts', 2, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Ad Creative', 'Design banners', 1, 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_dev';
UPDATE projects SET priority_level = 5 WHERE name = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Schema Design';
UPDATE departments SET office_location = 'Building A' WHERE code = 'ENG';
UPDATE project_members SET hours_allocated = 20 WHERE user_id = 1;

INSERT INTO departments (name, code, office_location) VALUES ('HR', 'HR', 'Building B');
INSERT INTO users (username, email, department_id, last_login) VALUES ('dave_hr', 'dave@company.com', 4, CURRENT_TIMESTAMP);
INSERT INTO projects (name, budget, start_date, manager_id, status, priority_level) VALUES ('Onboarding Refactor', 10000.00, '2023-03-01', 4, 'planned', 2);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Policy Review', 'Update handbook', 3, 10);
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (3, 4, 'Owner', 5);

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'charlie_sales';
UPDATE departments SET name = 'Engineering Excellence' WHERE code = 'ENG';
UPDATE project_tasks SET priority = 2 WHERE title = 'Ad Creative';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;