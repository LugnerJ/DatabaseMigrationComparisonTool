DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app_users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES app_users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES app_users(id),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES app_users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES app_users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO app_users (username, email, department_id) VALUES ('jdoe', 'john@example.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('asmith', 'alice@example.com', 1);
INSERT INTO users_profiles (user_id, first_name, last_name, bio) VALUES (1, 'John', 'Doe', 'Senior Engineer');
INSERT INTO users_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Alice', 'Smith', 'Project Manager');
INSERT INTO projects (title, description, manager_id, budget, status) VALUES ('Database Migration', 'Migrate to PG 16', 2, 50000.00, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Schema Design', 1, 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial schema created.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead');
UPDATE app_users SET is_active = FALSE WHERE username = 'jdoe';
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE projects SET budget = budget + 1000.00 WHERE id = 1;
UPDATE users_profiles SET bio = 'Updated Bio Text' WHERE user_id = 1;
UPDATE task_comments SET content = 'Archived' WHERE id = 1;
INSERT INTO app_users (username, email, department_id) VALUES ('bwayne', 'bruce@example.com', 2);
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (3, 'Bruce', 'Wayne');
INSERT INTO projects (title, status) VALUES ('Gotham Security', 'Pending');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Infrastructure Audit');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Consultant');
UPDATE departments SET name = 'HR & Talent' WHERE code = 'HR';
INSERT INTO app_users (username, email, department_id) VALUES ('ckent', 'clark@example.com', 2);
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (4, 'Clark', 'Kent');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Documentation');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Task added to sprint');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 4, 'Tech Writer');
UPDATE app_users SET department_id = 2 WHERE username = 'ckent';
UPDATE projects SET budget = 999999.99 WHERE title = 'Gotham Security';
INSERT INTO app_users (username, email) VALUES ('dprince', 'diana@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (5, 'Diana', 'Prince');
UPDATE users_profiles SET bio = 'Project Lead' WHERE user_id = 2;
UPDATE app_users SET is_active = TRUE WHERE username = 'jdoe';
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Review policies');
UPDATE projects SET status = 'Active' WHERE title = 'Gotham Security';
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Audit in progress');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 5, 'Security Liaison');
UPDATE departments SET name = 'Corporate Engineering' WHERE code = 'ENG';
INSERT INTO app_users (username, email) VALUES ('bwally', 'barry@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (6, 'Barry', 'Allen');
UPDATE projects SET description = 'Rapid deployment project' WHERE title = 'Gotham Security';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Refactor');
UPDATE task_comments SET content = 'Reviewing code' WHERE id = 2;
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 6, 'Contributor');
UPDATE app_users SET department_id = 1 WHERE username = 'bwally';
UPDATE projects SET budget = 75000.00 WHERE title = 'Database Migration';
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Refactoring started');
UPDATE users_profiles SET bio = 'Speedster' WHERE user_id = 6;
UPDATE app_users SET username = 'barry' WHERE username = 'bwally';
UPDATE projects SET status = 'Finished' WHERE status = 'Completed';
UPDATE app_users SET email = 'barry@centralcity.com' WHERE username = 'barry';
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Close ticket');
UPDATE task_comments SET content = 'Ticket closed' WHERE id = 3;
UPDATE project_assignments SET role = 'Lead Architect' WHERE role = 'Lead' AND user_id = 2;
INSERT INTO app_users (username, email) VALUES ('oqueen', 'oliver@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (7, 'Oliver', 'Queen');
UPDATE projects SET budget = 100000.00 WHERE id = 2;
UPDATE app_users SET department_id = 2 WHERE username = 'oqueen';
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Final Report');
UPDATE task_comments SET content = 'Report submission' WHERE id = 4;
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 7, 'Analyst');
UPDATE app_users SET is_active = FALSE WHERE username = 'ckent';
UPDATE users_profiles SET bio = 'Inactive' WHERE user_id = 4;
UPDATE projects SET status = 'Archived' WHERE status = 'Pending';
UPDATE task_comments SET content = 'Pending closure' WHERE id = 5;
UPDATE project_assignments SET role = 'Senior Analyst' WHERE role = 'Analyst' AND user_id = 7;
INSERT INTO app_users (username, email) VALUES ('hal', 'hal@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (8, 'Hal', 'Jordan');
UPDATE app_users SET department_id = 1 WHERE username = 'hal';
UPDATE projects SET description = 'Deep Space Audit' WHERE id = 2;
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cleanup');
UPDATE task_comments SET content = 'Cleaning up data' WHERE id = 6;
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 8, 'Maintenance');
UPDATE app_users SET email = 'hal@gl.com' WHERE username = 'hal';
UPDATE projects SET budget = 0.00 WHERE id = 1;
UPDATE users_profiles SET bio = 'Test Pilot' WHERE user_id = 8;
UPDATE app_users SET is_active = TRUE WHERE username = 'ckent';
UPDATE projects SET status = 'Active' WHERE id = 2;
UPDATE task_comments SET content = 'Verified' WHERE id = 6;
UPDATE project_assignments SET role = 'Senior Maintenance' WHERE user_id = 8;
UPDATE departments SET code = 'CE' WHERE code = 'ENG';
INSERT INTO app_users (username, email) VALUES ('arthur', 'arthur@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (9, 'Arthur', 'Curry');
UPDATE app_users SET department_id = 1 WHERE username = 'arthur';
UPDATE projects SET description = 'Atlantis Project' WHERE id = 1;
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Initialize');
UPDATE task_comments SET content = 'Project Init' WHERE id = 5;
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 9, 'Lead');
UPDATE app_users SET email = 'arthur@atlantis.com' WHERE username = 'arthur';
UPDATE projects SET budget = 999.99 WHERE id = 2;
UPDATE users_profiles SET bio = 'King' WHERE user_id = 9;
UPDATE app_users SET is_active = TRUE WHERE username = 'dprince';
UPDATE projects SET status = 'Ongoing' WHERE status = 'Active';
UPDATE task_comments SET content = 'Active' WHERE id = 1;
UPDATE project_assignments SET role = 'King' WHERE user_id = 9;
UPDATE departments SET name = 'Marine Research' WHERE code = 'CE';
INSERT INTO app_users (username, email) VALUES ('victor', 'victor@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (10, 'Victor', 'Stone');
UPDATE app_users SET department_id = 1 WHERE username = 'victor';
UPDATE projects SET description = 'Upgrade' WHERE id = 1;
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Update');
UPDATE task_comments SET content = 'Code update' WHERE id = 2;
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 10, 'Tech Support');
UPDATE app_users SET email = 'victor@star.com' WHERE username = 'victor';
UPDATE projects SET budget = 1200.00 WHERE id = 1;
UPDATE users_profiles SET bio = 'Cybernetic' WHERE user_id = 10;
UPDATE app_users SET is_active = TRUE WHERE username = 'victor';
UPDATE projects SET status = 'Completed' WHERE status = 'Ongoing';
UPDATE task_comments SET content = 'Completed' WHERE id = 3;
UPDATE project_assignments SET role = 'Engineer' WHERE user_id = 10;
UPDATE departments SET name = 'Cybernetics' WHERE code = 'CE';
UPDATE app_users SET username = 'vic' WHERE username = 'victor';
UPDATE users_profiles SET bio = 'Support' WHERE user_id = 10;
UPDATE projects SET status = 'Archived' WHERE id = 2;
UPDATE task_comments SET content = 'Done' WHERE id = 4;
UPDATE project_assignments SET role = 'Lead' WHERE user_id = 7;
UPDATE app_users SET email = 'vic@star.com' WHERE username = 'vic';
UPDATE projects SET budget = 500.00 WHERE id = 2;
UPDATE users_profiles SET bio = 'Retired' WHERE user_id = 7;
UPDATE app_users SET is_active = FALSE WHERE username = 'hal';
UPDATE projects SET status = 'Closed' WHERE id = 1;
UPDATE task_comments SET content = 'Closed' WHERE id = 5;
UPDATE project_assignments SET role = 'Support' WHERE user_id = 8;
UPDATE departments SET code = 'CYB' WHERE code = 'CE';
UPDATE app_users SET username = 'halj' WHERE username = 'hal';
UPDATE users_profiles SET bio = 'Pilot' WHERE user_id = 8;
UPDATE projects SET status = 'Closed' WHERE id = 2;
UPDATE task_comments SET content = 'Final' WHERE id = 6;
UPDATE project_assignments SET role = 'Manager' WHERE user_id = 9;
UPDATE app_users SET email = 'hal@corp.com' WHERE username = 'halj';
UPDATE projects SET budget = 0.00 WHERE id = 2;
UPDATE users_profiles SET bio = 'King' WHERE user_id = 9;
UPDATE app_users SET is_active = TRUE WHERE username = 'halj';
UPDATE projects SET status = 'Finished' WHERE id = 1;
UPDATE task_comments SET content = 'Finished' WHERE id = 1;
UPDATE project_assignments SET role = 'Admin' WHERE user_id = 1;
UPDATE departments SET name = 'HQ' WHERE code = 'CYB';
UPDATE app_users SET username = 'johnny' WHERE username = 'jdoe';
UPDATE users_profiles SET bio = 'User' WHERE user_id = 1;
UPDATE projects SET status = 'Finished' WHERE id = 2;
UPDATE task_comments SET content = 'Archived' WHERE id = 2;
UPDATE project_assignments SET role = 'User' WHERE user_id = 1;
UPDATE app_users SET email = 'johnny@home.com' WHERE username = 'johnny';
UPDATE projects SET budget = 0.00 WHERE id = 1;
UPDATE users_profiles SET bio = 'Standard' WHERE user_id = 1;
UPDATE app_users SET is_active = TRUE WHERE username = 'johnny';
UPDATE projects SET status = 'Closed' WHERE id = 2;
UPDATE task_comments SET content = 'Done' WHERE id = 3;
UPDATE project_assignments SET role = 'Member' WHERE user_id = 1;
UPDATE departments SET code = 'HQ1' WHERE code = 'CYB';
UPDATE app_users SET username = 'jdoe2' WHERE username = 'johnny';
UPDATE users_profiles SET bio = 'Account' WHERE user_id = 1;
UPDATE projects SET status = 'Closed' WHERE id = 1;
UPDATE task_comments SET content = 'End' WHERE id = 4;
UPDATE project_assignments SET role = 'Viewer' WHERE user_id = 1;
UPDATE app_users SET email = 'jdoe2@test.com' WHERE username = 'jdoe2'