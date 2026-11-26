DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_svc;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    hire_date DATE,
    last_login TIMESTAMP,
    metadata_info TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 0,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT,
    severity VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    allocated_percentage INTEGER DEFAULT 100
);
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Marketing', 'MKT-02', 250000.00);
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Human Resources', 'HR-03', 100000.00);
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Finance', 'FIN-04', 300000.00);
INSERT INTO company_departments (name, internal_code, budget) VALUES ('Legal', 'LEG-05', 150000.00);
INSERT INTO users_profiles (username, email, department_id, access_level) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO users_profiles (username, email, department_id, access_level) VALUES ('dev_one', 'dev1@corp.com', 1, 5);
INSERT INTO users_profiles (username, email, department_id, access_level) VALUES ('mkt_one', 'mkt1@corp.com', 2, 5);
INSERT INTO users_profiles (username, email, department_id, access_level) VALUES ('hr_one', 'hr1@corp.com', 3, 5);
INSERT INTO users_profiles (username, email, department_id, access_level) VALUES ('fin_one', 'fin1@corp.com', 4, 5);
INSERT INTO projects (title, description, priority_level, status, manager_id) VALUES ('Alpha Platform', 'Main development project', 1, 'in-progress', 1);
INSERT INTO projects (title, description, priority_level, status, manager_id) VALUES ('Beta Release', 'Marketing rollout', 2, 'planned', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, severity) VALUES (1, 'Setup DB', 2, '2024-12-01', 40, 'High');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, severity) VALUES (1, 'Write API', 2, '2024-12-15', 80, 'High');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, severity) VALUES (2, 'Campaign Prep', 3, '2024-12-20', 20, 'Medium');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure indices are optimized');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Work started on schema');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Planning endpoint structure');
INSERT INTO project_assignments (project_id, user_id, role_description, allocated_percentage) VALUES (1, 2, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, user_id, role_description, allocated_percentage) VALUES (2, 3, 'Marketing Lead', 50);
ALTER TABLE users_profiles ADD COLUMN internal_tags TEXT;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE DEFAULT CURRENT_DATE;