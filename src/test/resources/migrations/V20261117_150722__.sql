DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2) DEFAULT 0.00,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    hire_date DATE NOT NULL,
    salary_grade INTEGER DEFAULT 1,
    job_title VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 3,
    client_name VARCHAR(150),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(250) NOT NULL,
    task_priority VARCHAR(20) DEFAULT 'medium',
    status_code VARCHAR(20) DEFAULT 'pending',
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER REFERENCES users(user_id),
    allocated_hours INTEGER DEFAULT 0,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_details TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE users TO viewer_user;
GRANT SELECT ON TABLE departments TO viewer_user;
GRANT SELECT ON TABLE employee_details TO viewer_user;
GRANT SELECT ON TABLE projects TO viewer_user;
GRANT SELECT ON TABLE project_members TO viewer_user;
GRANT SELECT ON TABLE project_tasks TO viewer_user;
GRANT SELECT ON TABLE project_assignments TO viewer_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, client_name) VALUES ('Core Migration', 'Alpha Corp');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN security_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN comment_text TEXT;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status_code);
CREATE INDEX idx_assignment_date ON project_assignments(assignment_date);

COMMENT ON TABLE users IS 'Master user registry';
COMMENT ON TABLE departments IS 'Company organizational units';
COMMENT ON TABLE projects IS 'Active enterprise projects';
COMMENT ON TABLE project_tasks IS 'Task breakdown for projects';

INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initial Setup');

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(is_archived);
CREATE INDEX idx_tasks_priority ON project_tasks(task_priority);
CREATE INDEX idx_employees_dept ON employee_details(dept_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_projects_client ON projects(client_name);
CREATE INDEX idx_assignments_resource ON project_assignments(resource_id);

GRANT USAGE ON SCHEMA public TO viewer_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO viewer_user;
REVOKE ALL ON TABLE users FROM viewer_user;
GRANT SELECT (user_id, username, email) ON TABLE users TO viewer_user;