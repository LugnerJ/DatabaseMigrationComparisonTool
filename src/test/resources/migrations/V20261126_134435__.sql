DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS dev_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(id),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT developer_role TO dev_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_system (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO projects (name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Beta Project', 75000.00, 'planning');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Write Specs', 2, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Design API', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Unit Testing', 3, 15);
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 2, 'Developer');

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

INSERT INTO users_system (username, email) VALUES ('user_three', 'three@example.com');
INSERT INTO users_system (username, email) VALUES ('user_four', 'four@example.com');
INSERT INTO users_system (username, email) VALUES ('user_five', 'five@example.com');
INSERT INTO users_system (username, email) VALUES ('user_six', 'six@example.com');
INSERT INTO users_system (username, email) VALUES ('user_seven', 'seven@example.com');
INSERT INTO users_system (username, email) VALUES ('user_eight', 'eight@example.com');
INSERT INTO users_system (username, email) VALUES ('user_nine', 'nine@example.com');
INSERT INTO users_system (username, email) VALUES ('user_ten', 'ten@example.com');

UPDATE project_tasks SET details = 'High urgency task' WHERE priority = 1;
UPDATE projects SET status = 'in-progress' WHERE name = 'Alpha Project';
UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task A', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task B', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task C', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task D', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Task E', 3);

DELETE FROM project_tasks WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- End of migration script sequence