DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    birth_date DATE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON department_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON department_members TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE users ADD COLUMN role_type VARCHAR(20) DEFAULT 'employee';
ALTER TABLE departments ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN achieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE users_profiles ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE department_members ADD COLUMN designation VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(30);
ALTER TABLE project_milestones ADD COLUMN complexity_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id)