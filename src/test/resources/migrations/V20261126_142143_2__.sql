DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_read_only_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_category_id INT REFERENCES project_categories(category_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_only_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN complexity_level INT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users (username, email, phone_number, department) VALUES 
('admin_user', 'admin@example.com', '1234567890', 'IT'),
('project_lead', 'lead@example.com', '0987654321', 'Management'),
('developer_one', 'dev1@example.com', '5551234567', 'Engineering'),
('developer_two', 'dev2@example.com', '5557654321', 'Engineering'),
('tester_one', 'test1@example.com', '5550001111', 'QA'),
('designer_one', 'design1@example.com', '5559998888', 'Creative'),
('marketing_lead', 'market@example.com', '5554443333', 'Marketing'),
('support_agent', 'support@example.com', '5556667777', 'Support');

INSERT INTO projects (project_name, description, budget, status, priority_score, complexity_level) VALUES 
('Cloud Migration', 'Migrating services to AWS', 50000.00, 'In Progress', 10, 5),
('Mobile App Refresh', 'Update UI for iOS and Android', 25000.00, 'Planning', 8, 4),
('Database Optimization', 'Query tuning and index optimization', 15000.00, 'Completed', 7, 3),
('Security Audit', 'External vulnerability assessment', 30000.00, 'In Progress', 9, 4),
('API Integration', 'Connecting CRM with ERP system', 45000.00, 'Active', 8, 4);

INSERT INTO project_categories (name) VALUES 
('Development'),
('Operations'),
('Security'),
('Design'),
('Marketing');

INSERT INTO project_tasks (project_id, title, priority, completed, estimated_hours) VALUES 
(1, 'Define VPC architecture', 1, FALSE, 20),
(1, 'Setup RDS instances', 2, FALSE, 15),
(2, 'Wireframe design', 1, TRUE, 10),
(2, 'Prototype development', 2, FALSE, 40),
(3, 'Analyze slow queries', 1, TRUE, 8),
(3, 'Rebuild indexes', 2, TRUE, 5),
(4, 'Run penetration test', 1, FALSE, 30),
(5, 'Review API documentation', 1, FALSE, 12);

INSERT INTO project_members (project_id, user_id, role) VALUES 
(1, 2, 'Lead Architect'),
(1, 3, 'DevOps Engineer'),
(2, 6, 'UI Designer'),
(2, 3, 'Mobile Developer'),
(3, 4, 'Database Administrator'),
(4, 5, 'QA Lead'),
(5, 7, 'Product Owner');

UPDATE projects SET budget = budget * 1.1 WHERE status = 'In Progress';
UPDATE users SET is_active = FALSE WHERE department = 'Support';
UPDATE project_tasks SET priority = 3 WHERE priority = 2 AND completed = TRUE;
UPDATE project_members SET role = 'Senior Developer' WHERE role = 'Mobile Developer';

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES users(user_id);
ALTER TABLE project_categories ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;