DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_staff (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    role VARCHAR(100),
    email VARCHAR(255) UNIQUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    deadline DATE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    staff_id INTEGER REFERENCES department_staff(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO department_staff (dept_id, full_name, role, email) VALUES (1, 'Alice Smith', 'Lead Developer', 'alice@company.com');
INSERT INTO department_staff (dept_id, full_name, role, email) VALUES (1, 'Bob Jones', 'System Architect', 'bob@company.com');
INSERT INTO projects (dept_id, project_name, status, deadline) VALUES (1, 'Cloud Migration', 'In Progress', '2025-12-31');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Setup Database Cluster', 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Configure Load Balancer', 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Migrate User Data', 1, 80);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Main Office';
ALTER TABLE department_staff ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
INSERT INTO department_staff (dept_id, full_name, role, email) VALUES (2, 'Charlie Brown', 'Marketing Lead', 'charlie@company.com');
INSERT INTO projects (dept_id, project_name, status, deadline) VALUES (2, 'Global Campaign', 'Planning', '2025-06-30');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Design Banners', 3, 10);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Setup Social Ads', 2, 15);
UPDATE project_tasks SET is_completed = TRUE WHERE priority = 1 AND project_id = 1;
UPDATE projects SET progress_percentage = 50 WHERE project_name = 'Cloud Migration';
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';
DELETE FROM project_tasks WHERE estimated_hours < 5;
COMMIT;
VACUUM ANALYZE;