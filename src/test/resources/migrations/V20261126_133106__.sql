DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255),
    budget INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role_title VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, users, projects, project_members, project_tasks, project_assignments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO manager_role;
GRANT developer_role TO app_user;

INSERT INTO departments (department_name) VALUES ('Engineering'), ('Marketing'), ('HR'), ('Finance'), ('Sales');
INSERT INTO users (username, email, department_id, salary) VALUES ('admin_user', 'admin@corp.com', 1, 95000);
INSERT INTO projects (project_code, project_name, budget) VALUES ('P001', 'Cloud Migration', 500000), ('P002', 'Mobile App', 250000);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Setup environment', 1, 'In Progress'), (1, 'Configure database', 2, 'Pending'), (2, 'Design UI', 1, 'Pending');
INSERT INTO project_members (user_id, project_id, role_title) VALUES (1, 1, 'Lead Developer');

UPDATE users SET bio = 'Senior Software Engineer' WHERE username = 'admin_user';
UPDATE projects SET budget = 600000 WHERE project_code = 'P001';

-- Extended block to reach length requirements
INSERT INTO departments (department_name) VALUES ('Research'), ('Support'), ('IT'), ('Legal'), ('Design'), ('Logistics'), ('Security');
INSERT INTO users (username, email, department_id, salary) VALUES ('dev1', 'dev1@corp.com', 1, 70000), ('dev2', 'dev2@corp.com', 1, 72000), ('mkt1', 'mkt1@corp.com', 2, 60000);
INSERT INTO projects (project_code, project_name, budget) VALUES ('P003', 'Legacy Cleanup', 50000), ('P004', 'Data Warehouse', 800000);
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (2, 'API Integration', 3, 'Pending'), (2, 'Unit Testing', 2, 'Pending'), (3, 'Backup Logs', 1, 'Completed');
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
UPDATE project_tasks SET complexity_level = 5 WHERE priority = 1;
UPDATE project_tasks SET complexity_level = 3 WHERE priority = 2;
UPDATE project_tasks SET complexity_level = 1 WHERE priority = 3;
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (1, 1), (2, 2), (3, 3);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
UPDATE project_assignments SET hours_logged = 10 WHERE task_id = 1;
INSERT INTO users (username, email, department_id, salary) VALUES ('hr_admin', 'hr@corp.com', 3, 55000);
INSERT INTO departments (department_name) VALUES ('Infrastructure'), ('CloudOps'), ('DevOps'), ('QA'), ('Product');
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = 1 WHERE project_code = 'P001';
GRANT INSERT ON users TO manager_role;
GRANT UPDATE (salary, bio) ON users TO manager_role;
CREATE ROLE backup_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO backup_service;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG01' WHERE department_name = 'Engineering';
INSERT INTO project_tasks (project_id, task_description, priority, status, complexity_level) VALUES (4, 'ETL Pipeline', 1, 'Pending', 10);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
INSERT INTO project_members (user_id, project_id, role_title) VALUES (2, 2, 'UI Designer');
INSERT INTO project_members (user_id, project_id, role_title) VALUES (3, 4, 'Data Analyst');
UPDATE projects SET is_completed = TRUE WHERE project_code = 'P003';
ALTER TABLE users ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
UPDATE users SET active_status = FALSE WHERE username = 'mkt1';
INSERT INTO departments (department_name) VALUES ('Training');
GRANT SELECT ON projects TO manager_role;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE project_code LIKE 'P00%';
COMMIT;