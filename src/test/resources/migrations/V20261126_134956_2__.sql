DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    founded_date DATE,
    address_line1 TEXT,
    city VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES users_system(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO companies (name, tax_id) VALUES ('Global Corp', 'TX123456789');
INSERT INTO company_departments (company_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, project_name, budget) VALUES (1, 'Cloud Migration', 500000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, assignee_id, title) VALUES (1, 1, 'Setup Server');

INSERT INTO users_system (username, email) VALUES ('dev_member', 'dev@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assignee_id, title) VALUES (1, 2, 'Write documentation');

INSERT INTO users_system (username, email) VALUES ('qa_member', 'qa@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA Engineer');
INSERT INTO project_tasks (project_id, assignee_id, title) VALUES (1, 3, 'Test API Endpoints');

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT REFERENCES users_system(user_id);

INSERT INTO users_system (username, email) VALUES ('manager_user', 'mgr@example.com');
INSERT INTO company_departments (company_id, dept_name, manager_id) VALUES (1, 'Product', 4);
INSERT INTO projects (dept_id, project_name, budget) VALUES (1, 'Market Research', 25000.00);
INSERT INTO project_tasks (project_id, assignee_id, title, priority) VALUES (2, 4, 'Analyze Trends', 2);

ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_email ON users_system(email);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;