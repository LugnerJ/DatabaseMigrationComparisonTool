DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'In Progress');
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Brand Refresh', 2, '2023-02-01', 'Planning');

INSERT INTO users (username, email, first_name, last_name) VALUES ('jsmith', 'jsmith@corp.com', 'John', 'Smith');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Setup VPC', 'Configure the virtual network', 1);

INSERT INTO users (username, email, first_name, last_name) VALUES ('edoe', 'edoe@corp.com', 'Emma', 'Doe');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Designer');

INSERT INTO users (username, email, first_name, last_name) VALUES ('mrodriguez', 'mrodriguez@corp.com', 'Maria', 'Rodriguez');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (2, 4, 'Create Assets', 'Design new branding assets', 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10,2);

INSERT INTO users (username, email, first_name, last_name) VALUES ('tlee', 'tlee@corp.com', 'Tommy', 'Lee');
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building C', 150000.00);
INSERT INTO projects (project_name, dept_id, start_date, status) VALUES ('Facility Upgrade', 3, '2023-03-01', 'On Hold');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (3, 5, 'Paint Walls', 'Apply fresh paint to common areas', 3);

INSERT INTO users (username, email, first_name, last_name) VALUES ('skumar', 'skumar@corp.com', 'Sanjay', 'Kumar');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 6, 'Supervisor');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Security Audit', 'Review IAM policies', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (2, 4, 'Social Media Post', 'Announce redesign', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (3, 5, 'Floor Waxing', 'Clean floors', 4);

ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10,2);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);

UPDATE users SET department_id = 1 WHERE username = 'jsmith';
UPDATE users SET department_id = 2 WHERE username = 'mrodriguez';
UPDATE users SET department_id = 3 WHERE username = 'tlee';

INSERT INTO users (username, email, first_name, last_name) VALUES ('hkim', 'hkim@corp.com', 'Hana', 'Kim');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 7, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 7, 'Write Tests', 'Write unit tests for API', 1);

INSERT INTO users (username, email, first_name, last_name) VALUES ('bwilson', 'bwilson@corp.com', 'Bob', 'Wilson');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 8, 'Copywriter');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (2, 8, 'Draft Copy', 'Create landing page text', 2);

INSERT INTO users (username, email, first_name, last_name) VALUES ('lchen', 'lchen@corp.com', 'Li', 'Chen');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 9, 'Maintenance');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (3, 9, 'Fix HVAC', 'HVAC repair', 1);