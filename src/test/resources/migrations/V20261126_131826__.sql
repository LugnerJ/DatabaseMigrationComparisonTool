DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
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
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);

INSERT INTO users (username, email, department_id, bio) VALUES ('alice_dev', 'alice@company.com', 1, 'Senior Backend Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob_mark', 'bob@company.com', 2, 'Marketing Lead');
INSERT INTO users (username, email, department_id, bio) VALUES ('charlie_sales', 'charlie@company.com', 3, 'Account Manager');

INSERT INTO projects (title, description, manager_id, priority, status) VALUES ('Database Migration', 'Migrating legacy data', 1, 1, 'In Progress');
INSERT INTO projects (title, description, manager_id, priority, status) VALUES ('Q3 Campaign', 'Marketing blitz', 2, 2, 'Planning');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Schema', 1, '2024-01-15', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Clean', 1, '2024-01-20', 40);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE projects SET category = 'Marketing' WHERE id = 2;

UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 30;
UPDATE project_tasks SET priority_level = 'Medium' WHERE estimated_hours <= 30;

INSERT INTO users (username, email, department_id, bio) VALUES ('david_qa', 'david@company.com', 1, 'QA Specialist');
INSERT INTO users (username, email, department_id, bio) VALUES ('eve_hr', 'eve@company.com', NULL, 'HR Manager');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Tester');

UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE departments SET budget = budget - 10000 WHERE name = 'Sales';

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Social Ads', 2, '2024-02-01', 10, 'Low');

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';

UPDATE projects SET status = 'Planning' WHERE status IS NULL;

INSERT INTO users (username, email, department_id, bio) VALUES ('frank_support', 'frank@company.com', 3, 'Support Desk');

GRANT USAGE ON SCHEMA public TO read_only_user;

UPDATE users SET bio = 'Updated Profile' WHERE username = 'alice_dev';

ALTER TABLE users RENAME COLUMN bio TO profile_description;

INSERT INTO departments (name, budget) VALUES ('Legal', 100000.00);

DELETE FROM project_tasks WHERE estimated_hours < 5;

UPDATE projects SET progress_percentage = 25 WHERE title = 'Database Migration';

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Refactor Queries', 1, '2024-01-25', 15, 'Medium');

UPDATE users SET is_active = FALSE WHERE username = 'frank_support';

ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;

COMMIT;