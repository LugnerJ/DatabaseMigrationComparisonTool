DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    stock_count INTEGER DEFAULT 0,
    price NUMERIC(12, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(500),
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_level VARCHAR(20),
    event_message TEXT,
    source_module VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, inventory_items, user_profiles, projects, project_members, project_tasks, system_logs TO service_app;
GRANT SELECT ON categories, inventory_items, user_profiles, projects, project_members, project_tasks TO report_viewer;
INSERT INTO categories (name, description) VALUES ('Hardware', 'Computer hardware components');
INSERT INTO categories (name, description) VALUES ('Software', 'Applications and OS');
INSERT INTO categories (name, description) VALUES ('Office', 'General office supplies');
INSERT INTO inventory_items (sku, category_id, stock_count, price) VALUES ('HW-001', 1, 50, 299.99);
INSERT INTO inventory_items (sku, category_id, stock_count, price) VALUES ('SW-001', 2, 100, 49.50);
INSERT INTO inventory_items (sku, category_id, stock_count, price) VALUES ('OF-001', 3, 200, 5.00);
INSERT INTO user_profiles (username, email, is_admin) VALUES ('admin_user', 'admin@example.com', TRUE);
INSERT INTO user_profiles (username, email, is_admin) VALUES ('dev_user', 'dev@example.com', FALSE);
INSERT INTO projects (owner_id, title, status, budget) VALUES (1, 'Cloud Migration', 'in-progress', 50000.00);
INSERT INTO projects (owner_id, title, status, budget) VALUES (1, 'Database Refactor', 'planning', 25000.00);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Initial Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Data Migration Scripts', 2, 80);
INSERT INTO system_logs (event_level, event_message, source_module) VALUES ('INFO', 'Database migration applied successfully', 'migrations');
INSERT INTO system_logs (event_level, event_message, source_module) VALUES ('INFO', 'Users permissions updated', 'security');
ALTER TABLE inventory_items ADD COLUMN reorder_threshold INTEGER DEFAULT 10;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO system_logs (event_level, event_message, source_module) VALUES ('INFO', 'Schema enhancements completed', 'migrations');