DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);

INSERT INTO users (username, email, full_name, bio, department, employee_id) VALUES 
('jdoe', 'john@example.com', 'John Doe', 'Backend Developer', 'Engineering', 'EMP001'),
('asmith', 'alice@example.com', 'Alice Smith', 'Project Manager', 'Management', 'EMP002'),
('bwayne', 'bruce@example.com', 'Bruce Wayne', 'SysAdmin', 'IT', 'EMP003');

INSERT INTO projects (project_name, description, budget, client_name, internal_code) VALUES 
('Alpha', 'Infrastructure migration', 50000.00, 'GlobalCorp', 'PROJ-001'),
('Beta', 'Cloud deployment', 75000.00, 'DataTech', 'PROJ-002'),
('Gamma', 'Internal audit', 10000.00, 'FinanceDept', 'PROJ-003');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES 
(1, 'Setup Database', 1, 10),
(1, 'Configure Networking', 2, 5),
(2, 'Define Architecture', 1, 20),
(3, 'Review Logs', 3, 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES 
(1, 1, 'Starting database migration...'),
(1, 2, 'Ensure indexes are optimized.'),
(2, 3, 'Network configuration complete.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES 
(1, 1, 'Lead'),
(1, 3, 'Support'),
(2, 2, 'Lead');

UPDATE users SET bio = 'Senior ' || bio WHERE department = 'Engineering';
UPDATE projects SET status = 'Active' WHERE status IS NULL;
UPDATE tasks SET is_completed = TRUE WHERE priority > 2;
UPDATE task_comments SET content = UPPER(content) WHERE is_flagged = FALSE;
UPDATE project_assignments SET role_name = 'Manager' WHERE role_name = 'Lead' AND project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE is_active = TRUE;
UPDATE projects SET budget = budget * 1.10 WHERE client_name = 'GlobalCorp';
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP;
UPDATE task_comments SET reaction_code = 'OK' WHERE author_id = 1;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP;
UPDATE users SET full_name = 'Johnathan Doe' WHERE username = 'jdoe';
UPDATE projects SET internal_code = 'GC-' || internal_code WHERE client_name = 'GlobalCorp';
UPDATE tasks SET title = 'Fix: ' || title WHERE priority = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE content LIKE '%URGENT%';
UPDATE project_assignments SET role_name = 'Associate' WHERE role_name = 'Support';
UPDATE users SET email = REPLACE(email, '@example.com', '@corporate.com');
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE status = 'Active';
UPDATE tasks SET difficulty_rating = 5 WHERE estimated_hours > 15;
UPDATE task_comments SET content = 'Archived' WHERE created_at < CURRENT_DATE - INTERVAL '1 year';
UPDATE project_assignments SET user_id = 1 WHERE user_id = 3;