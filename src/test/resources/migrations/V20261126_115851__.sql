DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    role_type VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    allocated_quantity INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_role VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_id INTEGER,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES project_members(member_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated INTEGER,
    is_completed BOOLEAN
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;
GRANT SELECT ON departments TO reporting_analyst;
GRANT SELECT ON system_users TO reporting_analyst;
GRANT SELECT ON department_resources TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON audit_logs TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN employee_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE department_resources ADD COLUMN depreciation_rate REAL;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_exempt BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE system_users ADD COLUMN access_level INTEGER;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_assignments ADD COLUMN review_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN user_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255)