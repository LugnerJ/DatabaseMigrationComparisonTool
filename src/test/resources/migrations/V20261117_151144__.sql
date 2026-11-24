DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_app_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_user_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_app_user;
INSERT INTO departments (department_name, manager_name, budget_allocation) VALUES ('Engineering', 'Alice Smith', 500000.00);
INSERT INTO departments (department_name, manager_name, budget_allocation) VALUES ('Product', 'Bob Jones', 300000.00);
INSERT INTO users (username, email, department_id, role) VALUES ('jdoe', 'john.doe@example.com', 1, 'Developer');
INSERT INTO users (username, email, department_id, role) VALUES ('asmith', 'alice.smith@example.com', 1, 'Manager');
INSERT INTO projects (project_name, lead_user_id, status) VALUES ('Cloud Migration', 2, 'Active');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 40);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 1, 'Started working on the infrastructure');
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (2, 1, 'Waiting for source database access');
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 2, 'Ensure high availability is configured');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Primary Engineer');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN note TEXT;
INSERT INTO departments (department_name, manager_name, budget_allocation, internal_code) VALUES ('Sales', 'Charlie Brown', 200000.00, 'SLS-001');
INSERT INTO departments (department_name, manager_name, budget_allocation, internal_code) VALUES ('Marketing', 'Diana Prince', 150000.00, 'MKT-001');
INSERT INTO departments (department_name, manager_name, budget_allocation, internal_code) VALUES ('HR', 'Edward Norton', 100000.00, 'HR-001');
INSERT INTO users (username, email, department_id, role, phone_number) VALUES ('cbrown', 'cbrown@example.com', 3, 'Lead', '555-0101');
INSERT INTO users (username, email, department_id, role, phone_number) VALUES ('dprince', 'dprince@example.com', 4, 'Manager', '555-0102');
INSERT INTO users (username, email, department_id, role, phone_number) VALUES ('enorton', 'enorton@example.com', 5, 'Director', '555-0103');
INSERT INTO projects (project_name, lead_user_id, status, description) VALUES ('Website Redesign', 3, 'Planned', 'Refresh public site');
INSERT INTO projects (project_name, lead_user_id, status, description) VALUES ('Quarterly Review', 4, 'Active', 'Assess Q3 performance');
INSERT INTO project_milestones (project_id, milestone_name, completion_percentage, note) VALUES (2, 'Design Approval', 50, 'Pending client sign-off');
INSERT INTO project_milestones (project_id, milestone_name, completion_percentage, note) VALUES (3, 'Budget Finalized', 100, 'Under threshold');
INSERT INTO tasks (project_id, title, priority, estimated_hours, description) VALUES (2, 'UI Mockups', 2, 20, 'Create high fidelity wireframes');
INSERT INTO tasks (project_id, title, priority, estimated_hours, description) VALUES (3, 'Financial Report', 1, 15, 'Aggregate expenses');
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (3, 3, 'Make sure to follow brand guidelines');
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (4, 4, 'Reviewing the CSV data');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Lead Designer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 4, 'Financial Analyst');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 5, 'Reviewer');
UPDATE tasks SET priority = 3 WHERE priority < 2;
UPDATE projects SET status = 'Completed' WHERE status = 'Planned';
UPDATE users SET is_active = FALSE WHERE username = 'jdoe';
UPDATE departments SET budget_allocation = budget_allocation * 1.10 WHERE internal_code IS NOT NULL;
INSERT INTO tasks (project_id, title, priority, estimated_hours) SELECT project_id, 'Generic Task', 5, 5 FROM projects WHERE status = 'Active';
INSERT INTO task_comments (task_id, author_user_id, comment_text) SELECT task_id, 2, 'Automated task creation' FROM tasks WHERE title = 'Generic Task';
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
UPDATE departments SET location = 'New York' WHERE department_name = 'Engineering';
UPDATE departments SET location = 'London' WHERE department_name = 'Product';
UPDATE departments SET location = 'Tokyo' WHERE department_name = 'Sales';
UPDATE departments SET location = 'Berlin' WHERE department_name = 'Marketing';
UPDATE departments SET location = 'Paris' WHERE department_name = 'HR';
INSERT INTO users (username, email, department_id, role) VALUES ('guest_user', 'guest@example.com', 2, 'Guest');
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_app_user;
GRANT SELECT ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT ON task_comments TO migration_app_user;
GRANT SELECT ON users TO migration_app_user;