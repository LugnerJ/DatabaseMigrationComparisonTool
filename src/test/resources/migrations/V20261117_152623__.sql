DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON company_departments TO app_read_only;
GRANT SELECT ON user_profiles TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_members TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON task_comments TO app_read_only;
GRANT SELECT ON project_assignments TO app_read_only;

INSERT INTO company_departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO company_departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO company_departments (name, office_location, budget) VALUES ('Operations', 'Building A', 300000.00);
INSERT INTO company_departments (name, office_location, budget) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('bwayne', 'bwayne@example.com', 'Bruce', 'Wayne', 2);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('ckent', 'ckent@example.com', 'Clark', 'Kent', 3);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('dprince', 'dprince@example.com', 'Diana', 'Prince', 4);

INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Migration Alpha', 'System database migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Web Revamp', 'Redesigning public portal', '2023-06-01', '2023-12-01', 'Pending', 2);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Cloud Infra', 'Moving to cloud', '2024-01-01', '2024-06-01', 'Planning', 1);

INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'Schema Design', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'User Migration', 2, '2023-03-01', 2);
INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (2, 'Frontend Mockups', 1, '2023-07-01', 3);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started working on the design.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Looks good so far.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Ready for testing phase.');

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);

ALTER TABLE project_assignments ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE user_profiles ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;

UPDATE company_departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE user_profiles SET is_active = FALSE WHERE username = 'bwayne';
UPDATE project_tasks SET priority = 3 WHERE project_id = 1;
UPDATE projects SET status = 'Completed' WHERE title = 'Migration Alpha';
UPDATE task_comments SET content = 'Archived' WHERE comment_id = 1;

COMMIT;