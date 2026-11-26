DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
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
    allocated_hours INTEGER,
    start_date TIMESTAMP,
    end_date TIMESTAMP
);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'OPEN');
INSERT INTO project_tasks (task_title, priority) VALUES ('Init DB', 1);
INSERT INTO users (username, email) VALUES ('staff1', 'staff1@company.com');
INSERT INTO users (username, email) VALUES ('staff2', 'staff2@company.com');
INSERT INTO users (username, email) VALUES ('staff3', 'staff3@company.com');
INSERT INTO users (username, email) VALUES ('staff4', 'staff4@company.com');
INSERT INTO users (username, email) VALUES ('staff5', 'staff5@company.com');
INSERT INTO users (username, email) VALUES ('staff6', 'staff6@company.com');
INSERT INTO users (username, email) VALUES ('staff7', 'staff7@company.com');
INSERT INTO users (username, email) VALUES ('staff8', 'staff8@company.com');
INSERT INTO users (username, email) VALUES ('staff9', 'staff9@company.com');
INSERT INTO users (username, email) VALUES ('staff10', 'staff10@company.com');
INSERT INTO departments (dept_name, dept_code) VALUES ('HR', 'HRM');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Research', 'RND');
INSERT INTO departments (dept_name, dept_code) VALUES ('Support', 'SPT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Legal', 'LGL');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Logistics', 'LOG');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Beta', 10000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Gamma', 20000.00, 'CLOSED');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Delta', 30000.00, 'ONGOING');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Epsilon', 40000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Zeta', 60000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Eta', 70000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Theta', 80000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Iota', 90000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Kappa', 100000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Lambda', 110000.00, 'OPEN');

GRANT SELECT ON users TO staff_member;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT ALL ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO staff_member;
GRANT SELECT ON project_assignments TO staff_member;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN linked_in VARCHAR(100);
ALTER TABLE users ADD COLUMN github_url VARCHAR(200);
ALTER TABLE users ADD COLUMN website VARCHAR(200);
ALTER TABLE users ADD COLUMN preferred_lang VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN updated_by INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN;

GRANT SELECT ON users, departments, projects, project_members, project_tasks, task_comments, project_assignments TO staff_member;
GRANT ALL PRIVILEGES ON TABLE users, departments, projects, project_members, project_tasks, task_comments, project_assignments TO project_manager;