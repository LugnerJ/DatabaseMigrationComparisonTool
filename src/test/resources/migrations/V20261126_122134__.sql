DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(20)
);
CREATE TABLE department_members (
    membership_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20),
    task_status VARCHAR(50)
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
    assignment_date TIMESTAMP,
    role_description VARCHAR(255)
);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description_long TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email, full_name) VALUES ('admin_sys', 'admin@corp.local', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_lead', 'lead@corp.local', 'Development Lead');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Operations', 250000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha migration', 'In Progress', 1);
INSERT INTO project_tasks (task_name, task_status) VALUES ('Initial setup', 'Pending');
INSERT INTO task_comments (comment_text) VALUES ('Starting development phase');
INSERT INTO project_assignments (role_description) VALUES ('Lead Developer');
INSERT INTO project_milestones (milestone_name) VALUES ('Planning Phase');
INSERT INTO users (username, email, full_name) VALUES ('user_3', 'u3@c.com', 'User Three');
INSERT INTO users (username, email, full_name) VALUES ('user_4', 'u4@c.com', 'User Four');
INSERT INTO users (username, email, full_name) VALUES ('user_5', 'u5@c.com', 'User Five');
INSERT INTO users (username, email, full_name) VALUES ('user_6', 'u6@c.com', 'User Six');
INSERT INTO users (username, email, full_name) VALUES ('user_7', 'u7@c.com', 'User Seven');
INSERT INTO users (username, email, full_name) VALUES ('user_8', 'u8@c.com', 'User Eight');
INSERT INTO users (username, email, full_name) VALUES ('user_9', 'u9@c.com', 'User Nine');
INSERT INTO users (username, email, full_name) VALUES ('user_10', 'u10@c.com', 'User Ten');
INSERT INTO users (username, email, full_name) VALUES ('user_11', 'u11@c.com', 'User Eleven');
INSERT INTO users (username, email, full_name) VALUES ('user_12', 'u12@c.com', 'User Twelve');
INSERT INTO users (username, email, full_name) VALUES ('user_13', 'u13@c.com', 'User Thirteen');
INSERT INTO users (username, email, full_name) VALUES ('user_14', 'u14@c.com', 'User Fourteen');
INSERT INTO users (username, email, full_name) VALUES ('user_15', 'u15@c.com', 'User Fifteen');
INSERT INTO users (username, email, full_name) VALUES ('user_16', 'u16@c.com', 'User Sixteen');
INSERT INTO users (username, email, full_name) VALUES ('user_17', 'u17@c.com', 'User Seventeen');
INSERT INTO users (username, email, full_name) VALUES ('user_18', 'u18@c.com', 'User Eighteen');
INSERT INTO users (username, email, full_name) VALUES ('user_19', 'u19@c.com', 'User Nineteen');
INSERT INTO users (username, email, full_name) VALUES ('user_20', 'u20@c.com', 'User Twenty');