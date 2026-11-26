DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    employee_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    commenter_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE users_profiles TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin_user;

GRANT SELECT ON TABLE departments TO app_read_only_user;
GRANT SELECT ON TABLE users_profiles TO app_read_only_user;
GRANT SELECT ON TABLE projects TO app_read_only_user;
GRANT SELECT ON TABLE project_tasks TO app_read_only_user;
GRANT SELECT ON TABLE task_comments TO app_read_only_user;
GRANT SELECT ON TABLE project_assignments TO app_read_only_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Berlin', 100000.00);

INSERT INTO users_profiles (username, email, department_id, hire_date) VALUES ('jdoe', 'jdoe@company.com', 1, '2023-01-15');
INSERT INTO users_profiles (username, email, department_id, hire_date) VALUES ('asmith', 'asmith@company.com', 1, '2023-02-20');
INSERT INTO users_profiles (username, email, department_id, hire_date) VALUES ('bwayne', 'bwayne@company.com', 2, '2023-03-10');

INSERT INTO projects (project_name, manager_id, project_status, priority_level) VALUES ('Database Migration', 1, 'In-Progress', 1);
INSERT INTO projects (project_name, manager_id, project_status, priority_level) VALUES ('UI Redesign', 2, 'Planned', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Data Migration Scripting', 2, 40);

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Reviewing the constraints now.');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Data Engineer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 5;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_dept_name ON departments(department_name);

UPDATE departments SET budget = budget * 1.10 WHERE department_name = 'Engineering';
UPDATE users_profiles SET employee_level = 2 WHERE username = 'jdoe';
UPDATE projects SET project_status = 'Completed' WHERE project_name = 'Database Migration';
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1;

VACUUM ANALYZE departments;
VACUUM ANALYZE users_profiles;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments;