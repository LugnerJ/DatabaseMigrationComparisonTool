DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_score INTEGER DEFAULT 0,
    managed_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating SMALLINT DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
INSERT INTO users (username, email, department, rank_level) VALUES ('admin_user', 'admin@org.com', 'IT', 10);
INSERT INTO users (username, email, department, rank_level) VALUES ('dev_one', 'dev1@org.com', 'Engineering', 2);
INSERT INTO users (username, email, department, rank_level) VALUES ('dev_two', 'dev2@org.com', 'Engineering', 2);
INSERT INTO projects (project_name, budget, start_date, status, priority_score, managed_by) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'active', 5, 1);
INSERT INTO projects (project_name, budget, start_date, status, priority_score, managed_by) VALUES ('Beta Project', 75000.00, '2023-06-01', 'active', 8, 1);
INSERT INTO tasks (project_id, task_description, estimated_hours, difficulty_rating, assigned_to) VALUES (1, 'Initial Setup', 20, 3, 2);
INSERT INTO tasks (project_id, task_description, estimated_hours, difficulty_rating, assigned_to) VALUES (1, 'Data Migration', 40, 5, 3);
INSERT INTO tasks (project_id, task_description, estimated_hours, difficulty_rating, assigned_to) VALUES (2, 'Database Design', 30, 4, 2);
INSERT INTO tasks (project_id, task_description, estimated_hours, difficulty_rating, assigned_to) VALUES (2, 'API Integration', 50, 7, 3);
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (2, 3, 'Fullstack Developer');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE users SET bio = 'Senior Systems Architect with 15 years experience' WHERE username = 'admin_user';
UPDATE tasks SET severity_level = 'high' WHERE difficulty_rating > 5;
UPDATE tasks SET severity_level = 'medium' WHERE difficulty_rating BETWEEN 3 AND 5;
UPDATE tasks SET severity_level = 'low' WHERE difficulty_rating < 3;
UPDATE projects SET client_name = 'Global Corp' WHERE project_name = 'Alpha Project';
UPDATE projects SET client_name = 'Local Solutions' WHERE project_name = 'Beta Project';
UPDATE projects SET region = 'North America' WHERE project_name = 'Alpha Project';
UPDATE projects SET region = 'Europe' WHERE project_name = 'Beta Project';
ALTER TABLE tasks ALTER COLUMN task_description TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_assigned SET DEFAULT 'Contributor';
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'proposed';
ALTER TABLE tasks ALTER COLUMN difficulty_rating SET DEFAULT 1;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
INSERT INTO users (username, email, department, rank_level) VALUES ('tester_one', 'tester1@org.com', 'QA', 1);
INSERT INTO tasks (project_id, task_description, estimated_hours, difficulty_rating, assigned_to) VALUES (1, 'Regression Test', 15, 2, 4);
UPDATE tasks SET is_completed = TRUE, completion_date = CURRENT_TIMESTAMP WHERE task_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
DELETE FROM project_assignments WHERE user_id = 4;
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 4, 'QA Engineer');
UPDATE users SET rank_level = rank_level + 1 WHERE department = 'Engineering';
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
DELETE FROM tasks WHERE difficulty_rating = 0;
INSERT INTO tasks (project_id, task_description, estimated_hours, difficulty_rating, assigned_to) VALUES (2, 'Final Documentation', 10, 1, 3);
UPDATE projects SET end_date = '2024-12-31' WHERE project_id = 2;
INSERT INTO users (username, email, department, rank_level) VALUES ('temp_user', 'temp@org.com', 'General', 0);
UPDATE users SET is_active = FALSE WHERE username = 'temp_user';
DELETE FROM users WHERE username = 'temp_user';
COMMIT;