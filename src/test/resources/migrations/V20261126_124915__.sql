DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_id INTEGER REFERENCES roles(role_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    joined_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INTEGER UNIQUE REFERENCES project_tasks(task_id),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO roles (role_name, access_level) VALUES ('Administrator', 10), ('Manager', 5), ('Developer', 1);

INSERT INTO users (username, email, role_id) VALUES ('admin_user', 'admin@company.com', 1), ('dev_user', 'dev@company.com', 3);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00), ('Marketing', 'Building B', 200000.00);

INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Migration Engine', '2023-01-01', 1), ('Redesign', '2023-06-01', 2);

INSERT INTO project_tasks (project_id, task_title, priority, status) VALUES (1, 'Schema Design', 1, 'IN_PROGRESS'), (1, 'Data Migration', 2, 'TODO');

INSERT INTO task_details (task_id, description, estimated_hours, actual_hours) VALUES (1, 'Design relational schema for migrations', 40, 10), (2, 'Perform bulk load of legacy data', 80, 0);

INSERT INTO department_members (user_id, dept_id, joined_date) VALUES (1, 1, '2023-01-01'), (2, 1, '2023-02-01');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1), (1, 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started.'), (1, 2, 'Schema looks solid.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_details ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE department_members ADD COLUMN role_in_dept VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_details ADD COLUMN audit_trail TEXT;
ALTER TABLE roles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE department_members ADD COLUMN office_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;