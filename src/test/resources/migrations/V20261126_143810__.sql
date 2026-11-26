DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_rank INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    task_metadata TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_type VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_staff TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE users TO data_analyst;
GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE department_staff TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;
GRANT SELECT ON TABLE task_comments TO data_analyst;
GRANT SELECT ON TABLE project_assignments TO data_analyst;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_line_one VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN budget_spent NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO departments (dept_name) VALUES ('Engineering'), ('Marketing'), ('Sales'), ('Operations'), ('Finance'), ('HR'), ('Support');
INSERT INTO projects (project_name) VALUES ('Alpha Build'), ('Beta Testing'), ('Infrastructure Migration'), ('Cloud Optimization'), ('Q4 Strategy');

UPDATE projects SET status = 'active' WHERE project_name = 'Alpha Build';
UPDATE projects SET status = 'planning' WHERE project_name = 'Beta Testing';

INSERT INTO project_tasks (task_title, project_id) VALUES ('Setup Server', 1), ('Design UI', 1), ('Database Schema', 1);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Drafting mocks');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);

DELETE FROM task_comments WHERE comment_text = 'Drafting mocks';

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;