DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_by INTEGER REFERENCES employees(id),
    description TEXT
);
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO projects (title, description, status) VALUES ('Database Migration', 'Migrate internal systems to PostgreSQL', 'in-progress');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Schema design', 5, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Data integrity tests', 4, 2);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Pending review');
INSERT INTO project_assignments (project_id, task_id, assigned_by, description) VALUES (1, 1, 1, 'Core task');
INSERT INTO project_assignments (project_id, task_id, assigned_by, description) VALUES (1, 2, 2, 'Validation task');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO junior_developer_user;
GRANT SELECT ON employees TO junior_developer_user;
GRANT SELECT ON projects TO junior_developer_user;
GRANT SELECT, UPDATE ON project_tasks TO junior_developer_user;
GRANT SELECT, INSERT ON task_comments TO junior_developer_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS deadline_extension DATE;
INSERT INTO departments (name, code, budget, location) VALUES ('HR', 'HRD', 100000, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SLS', 300000, 'Building B');
INSERT INTO departments (name, code, budget, location) VALUES ('Research', 'RND', 450000, 'Building C');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 80000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Bob', 'White', 'bob.w@corp.com', 3, 90000, '555-0102');
INSERT INTO projects (title, description, status, manager_id) VALUES ('Q4 Roadmap', 'Finalize quarterly goals', 'planning', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Cloud Infra', 'Transition to cloud', 'active', 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, complexity_score) VALUES (2, 'Define scope', 3, 3, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, complexity_score) VALUES (2, 'Allocating resources', 2, 3, 5);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET complexity_score = 10 WHERE priority > 4;
DELETE FROM task_comments WHERE id = 1;
DELETE FROM project_assignments WHERE assignment_id = 1;