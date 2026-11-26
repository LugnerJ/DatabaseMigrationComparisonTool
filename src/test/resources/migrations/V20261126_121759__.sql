DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    manager_id INTEGER REFERENCES users(user_id),
    priority_rank INTEGER DEFAULT 0,
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(user_id),
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    tag_list VARCHAR(1000),
    category_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    phase_name VARCHAR(100),
    is_primary_assignee BOOLEAN DEFAULT TRUE,
    notes TEXT
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE ON users, projects, project_members, project_tasks, task_comments, project_assignments TO app_manager;
INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure Setup', 50000.00, 'active');
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Database Migration', 'in_progress', 40);
INSERT INTO task_comments (content, visibility_level) VALUES ('Starting the complex migration process now.', 1);
INSERT INTO project_members (role_name, access_level) VALUES ('Lead Developer', 5);
INSERT INTO project_assignments (hours_allocated, notes) VALUES (20, 'Primary development assignment');
INSERT INTO users (username, email, role_level) VALUES ('manager_a', 'manager_a@example.com', 5);
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy System Cleanup', 12000.00, 'pending');
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Clean redundant schemas', 'todo', 15);
INSERT INTO task_comments (content, visibility_level) VALUES ('Awaiting approval for cleanup phase.', 0);
INSERT INTO project_members (role_name, access_level) VALUES ('Cleanup Specialist', 2);
INSERT INTO project_assignments (hours_allocated, notes) VALUES (5, 'Initial research phase');
INSERT INTO users (username, email, role_level) VALUES ('developer_b', 'dev_b@example.com', 2);
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Integration', 85000.00, 'active');
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Auth setup', 'in_progress', 30);
INSERT INTO task_comments (content, visibility_level) VALUES ('Auth module integration testing', 1);
INSERT INTO project_members (role_name, access_level) VALUES ('Security Engineer', 4);
INSERT INTO project_assignments (hours_allocated, notes) VALUES (10, 'OAuth implementation');
INSERT INTO users (username, email, role_level) VALUES ('analyst_c', 'analyst@example.com', 3);
INSERT INTO projects (project_name, budget, status) VALUES ('Analytics Dashboard', 4500.00, 'draft');
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Metric extraction', 'todo', 12);
INSERT INTO task_comments (content, visibility_level) VALUES ('Data source verification required.', 0);
INSERT INTO project_members (role_name, access_level) VALUES ('Data Analyst', 3);
INSERT INTO project_assignments (hours_allocated, notes) VALUES (8, 'Source identification');
INSERT INTO users (username, email, role_level) VALUES ('hr_support', 'hr@example.com', 2);
INSERT INTO projects (project_name, budget, status) VALUES ('Internal Training', 2000.00, 'active');
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Scheduling sessions', 'todo', 4);
INSERT INTO task_comments (content, visibility_level) VALUES ('Room booking confirmed.', 0);
INSERT INTO project_members (role_name, access_level) VALUES ('Organizer', 2);
INSERT INTO project_assignments (hours_allocated, notes) VALUES (2, 'Meeting coordination');
INSERT INTO users (username, email, role_level) VALUES ('support_staff', 'support@example.com', 1);
INSERT INTO projects (project_name, budget, status) VALUES ('Knowledge Base', 500.00, 'active');
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Article indexing', 'in_progress', 6);
INSERT INTO task_comments (content, visibility_level) VALUES ('Wiki updates required.', 1);
INSERT INTO project_members (role_name, access_level) VALUES ('Support Lead', 3);
INSERT INTO project_assignments (hours_allocated, notes) VALUES (3, 'Documentation task');