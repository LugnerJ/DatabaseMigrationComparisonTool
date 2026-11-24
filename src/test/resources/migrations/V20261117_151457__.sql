DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    user_id INTEGER PRIMARY KEY REFERENCES app_users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    hire_date DATE,
    salary_level INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER REFERENCES app_users(id)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES app_users(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES app_users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES app_users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO app_users (username, email, department_id) VALUES ('jdoe', 'jdoe@corp.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('asmith', 'asmith@corp.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('bwayne', 'bwayne@corp.com', 2);
INSERT INTO projects (name, budget, start_date, created_by) VALUES ('Cloud Migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, created_by) VALUES ('Legacy Cleanup', 25000.00, '2023-06-01', 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize Postgres Cluster', 5, 1);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup App', 'Deploy Node.js container', 4, 2);
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Remove Tables', 'Drop obsolete historical tables', 3, 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup completed', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Adding more nodes next week', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Awaiting approval for production', 1);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 MVP', '2023-03-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 2 Testing', '2023-05-01');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Lead');
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE projects SET status = 'completed' WHERE id = 2;
UPDATE app_users SET phone_number = '555-0101' WHERE username = 'jdoe';
UPDATE app_users SET phone_number = '555-0102' WHERE username = 'asmith';
UPDATE app_users SET phone_number = '555-0103' WHERE username = 'bwayne';
ALTER TABLE employee_details ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(18, 2) DEFAULT 0.00;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO employee_details (user_id, first_name, last_name, salary_level) VALUES (1, 'John', 'Doe', 10);
INSERT INTO employee_details (user_id, first_name, last_name, salary_level) VALUES (2, 'Alice', 'Smith', 8);
INSERT INTO employee_details (user_id, first_name, last_name, salary_level) VALUES (3, 'Bruce', 'Wayne', 12);
UPDATE departments SET budget_cap = 100000.00 WHERE code = 'ENG';
UPDATE departments SET budget_cap = 50000.00 WHERE code = 'HR';
UPDATE departments SET budget_cap = 75000.00 WHERE code = 'SLS';
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 3;
UPDATE project_milestones SET description = 'Complete the core database architecture' WHERE id = 1;
UPDATE project_milestones SET description = 'Run load tests and performance tuning' WHERE id = 2;
COMMIT;