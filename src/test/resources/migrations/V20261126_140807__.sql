DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users_system(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users_system(user_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_system(user_id),
    role_assigned VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users_system TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA-05');
INSERT INTO users_system (user_id, username, email) VALUES (101, 'admin_user', 'admin@corp.com');
INSERT INTO users_system (user_id, username, email) VALUES (102, 'dev_lead', 'lead@corp.com');
INSERT INTO employee_profiles (user_id, first_name, last_name, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', '2020-01-15', 95000.00, 1);
INSERT INTO employee_profiles (user_id, first_name, last_name, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', '2021-03-22', 110000.00, 1);
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Cloud Migration', 500000.00, '2023-01-01', 'active');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('AI Research', 750000.00, '2023-06-01', 'planned');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, assigned_user_id) VALUES (1, 'Setup infrastructure', 1, 40, 102);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, assigned_user_id) VALUES (1, 'Database audit', 2, 20, 101);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started', 102);
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 102, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 101, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (2, 101, 'Owner');

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assigned_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);