DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 'SUPER');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (1, 'Initial Project', 'Migration Setup', 50000.00, 'ACTIVE', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Schema Setup', 'Initialize core tables', 10);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'MANAGER');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('dev_user', 'dev@corp.com', 'John', 'Doe', 'STANDARD');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (1, 'Secondary Project', 'Feature development', 25000.00, 'PLANNING', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (2, 'API Implementation', 'Build core endpoints', 40);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'DEVELOPER');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('test_user', 'test@corp.com', 'Jane', 'Smith', 'GUEST');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (1, 'Testing Project', 'QA Phase', 10000.00, 'REVIEW', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (3, 'Regression Testing', 'Manual test scripts', 20);
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'QA');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('manager_user', 'mgr@corp.com', 'Robert', 'Brown', 'MANAGER');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (4, 'Strategy Project', 'Market analysis', 75000.00, 'ON_HOLD', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (4, 'Market Research', 'Competitor study', 50);
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 4, 'MANAGER');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('guest_user', 'guest@corp.com', 'Alice', 'White', 'GUEST');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (4, 'Minor Fixes', 'Bug bounty', 5000.00, 'ACTIVE', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (5, 'CSS Patch', 'Update styles', 5);
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'GUEST');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('hr_user', 'hr@corp.com', 'Susan', 'Blue', 'HR');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (6, 'Employee Review', 'Annual cycles', 15000.00, 'ACTIVE', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (6, 'Survey Design', 'Form construction', 12);
INSERT INTO project_members (project_id, user_id, role) VALUES (6, 6, 'MANAGER');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('sales_user', 'sales@corp.com', 'Mike', 'Black', 'SALES');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (7, 'Campaign Alpha', 'Holiday launch', 100000.00, 'PLANNED', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (7, 'Ad Placement', 'Social media ads', 30);
INSERT INTO project_members (project_id, user_id, role) VALUES (7, 7, 'SALES');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('support_user', 'support@corp.com', 'Carl', 'Green', 'SUPPORT');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (8, 'Ticket Cleanup', 'Closing backlog', 2000.00, 'ACTIVE', 4);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (8, 'Ticket Batch 1', 'Categorizing items', 10);
INSERT INTO project_members (project_id, user_id, role) VALUES (8, 8, 'SUPPORT');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('arch_user', 'arch@corp.com', 'Elena', 'Gray', 'ARCHITECT');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (9, 'Cloud Migration', 'Infrastructure audit', 200000.00, 'ACTIVE', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (9, 'Compute Analysis', 'VM sizing', 80);
INSERT INTO project_members (project_id, user_id, role) VALUES (9, 9, 'ARCHITECT');
INSERT INTO users (username, email, first_name, last_name, account_type) VALUES ('ops_user', 'ops@corp.com', 'Frank', 'Gold', 'OPERATIONS');
INSERT INTO projects (owner_id, title, description, budget, status, priority) VALUES (10, 'Uptime Project', 'Network stability', 30000.00, 'ACTIVE', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (10, 'Server Patching', 'Security hardening', 25);
INSERT INTO project_members (project_id, user_id, role) VALUES (10, 10, 'OPERATIONS')