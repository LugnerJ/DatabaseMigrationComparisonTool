DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS category_mapping;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER REFERENCES users(id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by INTEGER REFERENCES users(id),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_items (
    id SERIAL PRIMARY KEY,
    item_code VARCHAR(50) UNIQUE,
    quantity INTEGER DEFAULT 0,
    warehouse_location VARCHAR(100),
    restock_level INTEGER
);

CREATE TABLE category_mapping (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_category_id INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 400000.00);

INSERT INTO users (username, email, department_id, bio) VALUES ('admin_user', 'admin@corp.com', 1, 'System Administrator');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_one', 'dev1@corp.com', 1, 'Frontend Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_two', 'dev2@corp.com', 1, 'Backend Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('hr_lead', 'hr@corp.com', 2, 'HR Manager');
INSERT INTO users (username, email, department_id, bio) VALUES ('mark_lead', 'marketing@corp.com', 3, 'Marketing Lead');

INSERT INTO projects (title, description, owner_id, status) VALUES ('Migration V1', 'Legacy DB Migration', 1, 'active');
INSERT INTO projects (title, description, owner_id, status) VALUES ('Cloud Infra', 'Cloud Setup', 2, 'active');
INSERT INTO projects (title, description, owner_id, status) VALUES ('HR Portal', 'Employee Onboarding', 4, 'planned');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_user_id) VALUES (1, 'Clean Data', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_user_id) VALUES (1, 'Schema Mapping', 4, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_user_id) VALUES (2, 'Deploy VPC', 5, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_user_id) VALUES (3, 'Design UI', 3, 4);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Needs more normalization', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Mapping looks good', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Waiting for approvals', 1);

INSERT INTO inventory_items (item_code, quantity, warehouse_location, restock_level) VALUES ('HW-001', 50, 'A1', 10);
INSERT INTO inventory_items (item_code, quantity, warehouse_location, restock_level) VALUES ('SW-001', 20, 'B1', 5);
INSERT INTO inventory_items (item_code, quantity, warehouse_location, restock_level) VALUES ('HW-002', 100, 'A2', 20);

INSERT INTO category_mapping (category_name, parent_category_id) VALUES ('Hardware', NULL);
INSERT INTO category_mapping (category_name, parent_category_id) VALUES ('Servers', 1);
INSERT INTO category_mapping (category_name, parent_category_id) VALUES ('Laptops', 1);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE inventory_items ADD COLUMN last_audit TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;
ALTER TABLE category_mapping ADD COLUMN depth INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN supplier_name VARCHAR(255);