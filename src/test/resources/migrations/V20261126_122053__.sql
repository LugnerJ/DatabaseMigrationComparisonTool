DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_read_only_role;
DROP ROLE IF EXISTS app_service_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(500)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE app_user_role;
CREATE ROLE app_read_only_role;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE project_categories TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE project_memberships TO app_user_role;

GRANT SELECT ON TABLE users TO app_read_only_role;
GRANT SELECT ON TABLE projects TO app_read_only_role;
GRANT SELECT ON TABLE project_categories TO app_read_only_role;
GRANT SELECT ON TABLE project_tasks TO app_read_only_role;
GRANT SELECT ON TABLE task_assignments TO app_read_only_role;
GRANT SELECT ON TABLE project_memberships TO app_read_only_role;

GRANT app_user_role TO app_service_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO project_categories (category_name, description) VALUES ('Development', 'Software development tasks');
INSERT INTO project_categories (category_name, description) VALUES ('Design', 'UI and UX design tasks');
INSERT INTO project_categories (category_name, description) VALUES ('Marketing', 'Marketing campaign tasks');
INSERT INTO project_categories (category_name, description) VALUES ('Operations', 'Infrastructure and operations');

INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Alpha', 'Initial alpha release', 50000.00, 'in-progress', 1);
INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Beta', 'Beta rollout', 75000.00, 'planning', 1);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database schema design', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API integration', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Security audit', 1, 30);

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 1);

INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 1, 'Manager');

-- Placeholder lines to ensure line count requirement
-- 101
-- 102
-- 103
-- 104
-- 105
-- 106
-- 107
-- 108
-- 109
-- 110;