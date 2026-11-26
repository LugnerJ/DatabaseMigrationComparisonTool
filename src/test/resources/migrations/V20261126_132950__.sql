DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Database migration tasks', 5000.00);
INSERT INTO tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Initial Schema', 1, 10);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('dev3', 'dev3@example.com');
INSERT INTO users (username, email) VALUES ('dev4', 'dev4@example.com');
INSERT INTO users (username, email) VALUES ('dev5', 'dev5@example.com');
INSERT INTO projects (project_name, description) VALUES ('Project B', 'Marketing Campaign');
INSERT INTO projects (project_name, description) VALUES ('Project C', 'Internal Tooling');
INSERT INTO projects (project_name, description) VALUES ('Project D', 'Research');
INSERT INTO projects (project_name, description) VALUES ('Project E', 'UI Overhaul');
INSERT INTO tasks (project_id, task_title, priority) VALUES (2, 'Design Phase', 2);
INSERT INTO tasks (project_id, task_title, priority) VALUES (2, 'Prototype', 3);
INSERT INTO tasks (project_id, task_title, priority) VALUES (3, 'Refactoring', 1);
INSERT INTO tasks (project_id, task_title, priority) VALUES (3, 'Testing', 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Designer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 4, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 5, 'Analyst');
INSERT INTO users (username, email) VALUES ('user6', 'user6@example.com');
INSERT INTO users (username, email) VALUES ('user7', 'user7@example.com');
INSERT INTO users (username, email) VALUES ('user8', 'user8@example.com');
INSERT INTO users (username, email) VALUES ('user9', 'user9@example.com');
INSERT INTO users (username, email) VALUES ('user10', 'user10@example.com');
INSERT INTO users (username, email) VALUES ('user11', 'user11@example.com');
INSERT INTO users (username, email) VALUES ('user12', 'user12@example.com');
INSERT INTO users (username, email) VALUES ('user13', 'user13@example.com');
INSERT INTO users (username, email) VALUES ('user14', 'user14@example.com');
INSERT INTO users (username, email) VALUES ('user15', 'user15@example.com');
INSERT INTO users (username, email) VALUES ('user16', 'user16@example.com');
INSERT INTO users (username, email) VALUES ('user17', 'user17@example.com');
INSERT INTO users (username, email) VALUES ('user18', 'user18@example.com');
INSERT INTO users (username, email) VALUES ('user19', 'user19@example.com');
INSERT INTO users (username, email) VALUES ('user20', 'user20@example.com');
INSERT INTO users (username, email) VALUES ('user21', 'user21@example.com');
INSERT INTO users (username, email) VALUES ('user22', 'user22@example.com');
INSERT INTO users (username, email) VALUES ('user23', 'user23@example.com');
INSERT INTO users (username, email) VALUES ('user24', 'user24@example.com');
INSERT INTO users (username, email) VALUES ('user25', 'user25@example.com');
INSERT INTO users (username, email) VALUES ('user26', 'user26@example.com');
INSERT INTO users (username, email) VALUES ('user27', 'user27@example.com');
INSERT INTO users (username, email) VALUES ('user28', 'user28@example.com');
INSERT INTO users (username, email) VALUES ('user29', 'user29@example.com');
INSERT INTO users (username, email) VALUES ('user30', 'user30@example.com');
INSERT INTO users (username, email) VALUES ('user31', 'user31@example.com');
INSERT INTO users (username, email) VALUES ('user32', 'user32@example.com');
INSERT INTO users (username, email) VALUES ('user33', 'user33@example.com');
INSERT INTO users (username, email) VALUES ('user34', 'user34@example.com');
INSERT INTO users (username, email) VALUES ('user35', 'user35@example.com');
INSERT INTO users (username, email) VALUES ('user36', 'user36@example.com');
INSERT INTO users (username, email) VALUES ('user37', 'user37@example.com');
INSERT INTO users (username, email) VALUES ('user38', 'user38@example.com');
INSERT INTO users (username, email) VALUES ('user39', 'user39@example.com');
INSERT INTO users (username, email) VALUES ('user40', 'user40@example.com');
INSERT INTO users (username, email) VALUES ('user41', 'user41@example.com');
INSERT INTO users (username, email) VALUES ('user42', 'user42@example.com');
INSERT INTO users (username, email) VALUES ('user43', 'user43@example.com');
INSERT INTO users (username, email) VALUES ('user44', 'user44@example.com');
INSERT INTO users (username, email) VALUES ('user45', 'user45@example.com');
INSERT INTO users (username, email) VALUES ('user46', 'user46@example.com');
INSERT INTO users (username, email) VALUES ('user47', 'user47@example.com');
INSERT INTO users (username, email) VALUES ('user48', 'user48@example.com');
INSERT INTO users (username, email) VALUES ('user49', 'user49@example.com');
INSERT INTO users (username, email) VALUES ('user50', 'user50@example.com');
INSERT INTO users (username, email) VALUES ('user51', 'user51@example.com');
INSERT INTO users (username, email) VALUES ('user52', 'user52@example.com');
INSERT INTO users (username, email) VALUES ('user53', 'user53@example.com');
INSERT INTO users (username, email) VALUES ('user54', 'user54@example.com');
INSERT INTO users (username, email) VALUES ('user55', 'user55@example.com');
INSERT INTO users (username, email) VALUES ('user56', 'user56@example.com');
INSERT INTO users (username, email) VALUES ('user57', 'user57@example.com');
INSERT INTO users (username, email) VALUES ('user58', 'user58@example.com');
INSERT INTO users (username, email) VALUES ('user59', 'user59@example.com');
INSERT INTO users (username, email) VALUES ('user60', 'user60@example.com');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER