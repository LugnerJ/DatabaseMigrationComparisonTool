DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS report_reader;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    active_assignment BOOLEAN DEFAULT TRUE
);
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_reader;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Database Refactoring Project', 50000.00, 'active');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'John', 'Doe', 'Engineering');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Design Schema', 5, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration script generated.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (2, 'Jane', 'Smith', 'DevOps');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Review Constraints', 4, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Will review the constraints tomorrow.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 2, 50);
INSERT INTO system_users (username, email) VALUES ('manager_user', 'manager@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (3, 'Bob', 'Johnson', 'Management');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Final Approval', 3, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Awaiting final documentation.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 3, 20);
INSERT INTO system_users (username, email) VALUES ('auditor_user', 'audit@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (4, 'Alice', 'Williams', 'Compliance');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Compliance check passed.');
INSERT INTO system_users (username, email) VALUES ('qa_user', 'qa@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (5, 'Charlie', 'Brown', 'QA');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Unit Testing', 2, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 5, 'Tests are running.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'QA Engineer');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 5, 80);
INSERT INTO system_users (username, email) VALUES ('support_user', 'support@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (6, 'Dana', 'White', 'Support');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 6, 'Ticket created for deployment.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Support Specialist');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 6, 10);
INSERT INTO system_users (username, email) VALUES ('intern_user', 'intern@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (7, 'Eve', 'Davis', 'Intern');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 7, 'Helping with documentation.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 7, 'Assistant');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 7, 100);
INSERT INTO system_users (username, email) VALUES ('contractor_user', 'contractor@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (8, 'Frank', 'Miller', 'Contractor');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'DB Backup', 1, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 8, 'Performing full backup.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 8, 'Database Admin');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 8, 40);
INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (9, 'Grace', 'Hopper', 'Visitor');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 9, 'Looks good.');
INSERT INTO system_users (username, email) VALUES ('ops_user', 'ops@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (10, 'Hank', 'Hill', 'Operations');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Server Config', 5, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 10, 'Configuring load balancers.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 10, 'Operations Lead');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 10, 90)