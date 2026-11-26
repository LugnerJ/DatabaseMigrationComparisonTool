DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_title VARCHAR(500),
    task_details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('jdoe', 'jdoe@example.com', 1, 'Lead Developer');
INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('asmith', 'asmith@example.com', 2, 'HR Manager');
INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('rwhite', 'rwhite@example.com', 3, 'Marketing Lead');

INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Alpha System', 50000.00, 'in-progress', 1);
INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Beta Launch', 75000.00, 'planning', 3);

INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Database Schema Design', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'API Implementation', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'Campaign Strategy', 15);

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN certification_date DATE;
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(255);

CREATE VIEW vw_project_summary AS 
SELECT p.project_name, u.username as manager_name, count(t.id) as task_count
FROM projects p 
LEFT JOIN users_profiles u ON p.manager_id = u.id
LEFT JOIN project_tasks t ON p.id = t.project_id
GROUP BY p.project_name, u.username;

CREATE VIEW vw_user_dept AS
SELECT u.username, d.name as dept_name
FROM users_profiles u
JOIN departments d ON u.department_id = d.id;

UPDATE users_profiles SET internal_rank = 1 WHERE username = 'jdoe';
UPDATE users_profiles SET internal_rank = 2 WHERE username = 'asmith';
UPDATE users_profiles SET internal_rank = 3 WHERE username = 'rwhite';

UPDATE projects SET version_number = '1.0.0' WHERE project_name = 'Alpha System';
UPDATE projects SET version_number = '0.5.0' WHERE project_name = 'Beta Launch';

UPDATE project_tasks SET priority_label = 'High' WHERE estimated_hours > 30;
UPDATE project_tasks SET priority_label = 'Medium' WHERE estimated_hours BETWEEN 15 AND 30;

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Lead');

COMMENT ON TABLE projects IS 'Stores data regarding company projects';
COMMENT ON COLUMN projects.budget IS 'Total project allocated funds';
COMMENT ON TABLE users_profiles IS 'Employee details';
COMMENT ON TABLE departments IS 'Company divisions';