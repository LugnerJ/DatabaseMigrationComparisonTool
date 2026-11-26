DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_activities;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS access_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_activities (
    activity_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    activity_type VARCHAR(100),
    performed_by INTEGER REFERENCES employees(employee_id),
    activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    user_id INTEGER REFERENCES employees(employee_id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_performed VARCHAR(255)
);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_activities TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE access_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE access_logs ADD COLUMN request_method VARCHAR(10);
INSERT INTO employees (full_name, email, salary) VALUES ('John Doe', 'john@company.com', 80000);
INSERT INTO employees (full_name, email, salary) VALUES ('Jane Smith', 'jane@company.com', 95000);
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000);
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('Web Redesign', 'Planning');
INSERT INTO tasks (title, description, priority) VALUES ('DB Setup', 'Initialize databases', 1);
INSERT INTO tasks (title, description, priority) VALUES ('API Build', 'Create endpoints', 2);
INSERT INTO task_activities (activity_type) VALUES ('Login');
INSERT INTO task_activities (activity_type) VALUES ('Logout');
INSERT INTO task_comments (comment_text) VALUES ('Starting work');
INSERT INTO task_comments (comment_text) VALUES ('Completed section');
INSERT INTO project_assignments (role) VALUES ('Lead');
INSERT INTO project_assignments (role) VALUES ('Contributor');
INSERT INTO access_logs (user_name, action_performed) VALUES ('admin', 'Create user');
INSERT INTO access_logs (user_name, action_performed) VALUES ('manager', 'Update project');