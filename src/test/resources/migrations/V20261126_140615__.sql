DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget DECIMAL(12, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INTEGER,
    action VARCHAR(10),
    performed_by VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;
GRANT SELECT ON users TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE task_assignments ADD COLUMN comment TEXT;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (name, budget, status) VALUES ('Initial Infrastructure', 50000.00, 'active');
INSERT INTO project_categories (name, description) VALUES ('Development', 'Software engineering tasks');
INSERT INTO project_categories (name, description) VALUES ('Marketing', 'Promotion and outreach');
INSERT INTO project_categories (name, description) VALUES ('HR', 'Human resources and recruitment');
INSERT INTO project_categories (name, description) VALUES ('Finance', 'Budgeting and accounting');
INSERT INTO project_categories (name, description) VALUES ('Support', 'Customer assistance');
INSERT INTO project_categories (name, description) VALUES ('Research', 'Market and product research');
INSERT INTO project_categories (name, description) VALUES ('Design', 'UI/UX and creative tasks');
INSERT INTO project_categories (name, description) VALUES ('Testing', 'Quality assurance');
INSERT INTO project_categories (name, description) VALUES ('Legal', 'Compliance and contracts');
INSERT INTO project_categories (name, description) VALUES ('Ops', 'Daily operations');
INSERT INTO project_categories (name, description) VALUES ('Sales', 'Business development');
INSERT INTO project_categories (name, description) VALUES ('Management', 'Strategic planning');
INSERT INTO project_categories (name, description) VALUES ('Security', 'Infrastructure protection');
INSERT INTO project_categories (name, description) VALUES ('Public Relations', 'Media relations');
INSERT INTO project_categories (name, description) VALUES ('Logistics', 'Supply chain management');
INSERT INTO project_categories (name, description) VALUES ('Maintenance', 'Service upkeep');
INSERT INTO project_categories (name, description) VALUES ('Training', 'Employee development');
INSERT INTO project_categories (name, description) VALUES ('Facilities', 'Office management');
INSERT INTO project_categories (name, description) VALUES ('Data Science', 'Advanced analytics');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('users', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action, performed_by) VALUES ('project_categories', 'INSERT', 'admin');