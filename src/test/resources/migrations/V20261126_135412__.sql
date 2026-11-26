DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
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
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, user_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Product', 'PROD', 250000.00);
INSERT INTO users (username, email, department_id, bio) VALUES ('alice', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob', 'bob@company.com', 2, 'Product Manager');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Migration Alpha', '2023-01-01', 2, 'active');
INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (1, 'API Implementation', 2, 80);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Project Lead');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
UPDATE departments SET budget = budget * 1.1 WHERE code = 'ENG';
UPDATE users SET is_active = FALSE WHERE username = 'bob' AND id > 0;
UPDATE tasks SET priority = 3 WHERE priority = 1 AND estimated_hours > 30;
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 100000.00);
INSERT INTO users (username, email, department_id, bio) VALUES ('charlie', 'charlie@company.com', 3, 'Marketing Lead');
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'active';
INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (1, 'Final Documentation', 3, 10);
UPDATE users SET bio = 'Updated Profile' WHERE id = 1;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HRM', 50000.00);
UPDATE departments SET budget = 60000.00 WHERE code = 'HRM';
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
UPDATE tasks SET assigned_to = 1 WHERE name = 'API Implementation';
UPDATE projects SET archived = TRUE WHERE id = 1;
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 200000.00);
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice';
UPDATE users SET hire_date = '2020-05-15' WHERE username = 'alice';
UPDATE users SET office_location = 'New York' WHERE username = 'alice';
INSERT INTO tasks (project_id, name, priority, estimated_hours) VALUES (1, 'Cleanup', 3, 5);
UPDATE projects SET description = 'Main alpha migration' WHERE id = 1;
UPDATE departments SET name = 'Engineering Global' WHERE code = 'ENG';
UPDATE users SET is_active = TRUE WHERE username = 'alice';
UPDATE tasks SET priority = 2 WHERE name = 'Cleanup';
INSERT INTO departments (name, code, budget) VALUES ('Legal', 'LGL', 75000.00);
UPDATE departments SET budget = 80000.00 WHERE code = 'LGL';
UPDATE users SET bio = 'Legal Counsel' WHERE username = 'dave';
UPDATE projects SET status = 'closed' WHERE id = 1;
UPDATE tasks SET due_date = '2023-12-31' WHERE name = 'Final Documentation';
INSERT INTO departments (name, code, budget) VALUES ('Support', 'SPT', 40000.00);
UPDATE users SET phone_number = '555-0202' WHERE username = 'bob';
UPDATE users SET hire_date = '2021-06-20' WHERE username = 'bob';
UPDATE users SET office_location = 'London' WHERE username = 'bob';
UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET archived = TRUE WHERE status = 'closed';
UPDATE departments SET name = 'Customer Support' WHERE code = 'SPT';
UPDATE users SET bio = 'Support Lead' WHERE username = 'charlie';
UPDATE tasks SET priority = 1 WHERE name = 'Final Documentation';
UPDATE projects SET description = 'Completed Migration' WHERE id = 1;
UPDATE departments SET budget = 45000.00 WHERE code = 'SPT';
UPDATE users SET phone_number = '555-0303' WHERE username = 'charlie';
UPDATE users SET hire_date = '2022-01-10' WHERE username = 'charlie';
UPDATE users SET office_location = 'Berlin' WHERE username = 'charlie';
UPDATE tasks SET estimated_hours = 12 WHERE id = 3;
UPDATE projects SET status = 'archived' WHERE id = 1;
UPDATE departments SET name = 'Sales and Growth' WHERE code = 'SLS';
UPDATE users SET bio = 'Growth Manager' WHERE username = 'dave';
UPDATE tasks SET due_date = '2024-01-01' WHERE id = 2;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE departments SET budget = 220000.00 WHERE code = 'SLS';
UPDATE users SET phone_number = '555-0404' WHERE username = 'dave';
UPDATE users SET hire_date = '2023-03-01' WHERE username = 'dave';
UPDATE users SET office_location = 'San Francisco' WHERE username = 'dave';
UPDATE tasks SET priority = 2 WHERE id = 3;
UPDATE projects SET archived = TRUE WHERE id = 1;
UPDATE departments SET name = 'Legal Affairs' WHERE code = 'LGL';
UPDATE users SET bio = 'Lead Developer' WHERE username = 'alice';
UPDATE tasks SET completed_at = '2023-12-31 23:59:59' WHERE id = 3;
UPDATE projects SET status = 'archived' WHERE id = 1;
UPDATE departments SET budget = 85000.00 WHERE code = 'LGL';
UPDATE users SET phone_number = '555-0102' WHERE username = 'alice';
UPDATE users SET hire_date = '2020-06-01' WHERE username = 'alice';
UPDATE users SET office_location = 'New York' WHERE username = 'alice';
UPDATE tasks SET priority = 1 WHERE id = 3;
UPDATE projects SET description = 'Final Archive' WHERE id = 1;
UPDATE departments SET name = 'Support Team' WHERE code = 'SPT';
UPDATE users SET bio = 'Head of Support' WHERE username = 'charlie';
UPDATE tasks SET due_date = '2024-01-02' WHERE id = 2;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE departments SET budget = 46000.00 WHERE code = 'SPT';
UPDATE users SET phone_number = '555-0304' WHERE username = 'charlie';
UPDATE users SET hire_date = '2022-02-01' WHERE username = 'charlie';
UPDATE users SET office_location = 'Berlin' WHERE username = 'charlie';
UPDATE tasks SET priority = 2 WHERE id = 3;
UPDATE projects SET archived = TRUE WHERE id = 1;
UPDATE departments SET name = 'Legal Department' WHERE code = 'LGL';
UPDATE users SET bio = 'Chief Legal' WHERE username = 'dave';
UPDATE tasks SET completed_at = '2024-01-01 10:00:00' WHERE id = 3;
UPDATE projects SET status = 'archived' WHERE id = 1;
UPDATE departments SET budget = 90000.00 WHERE code = 'LGL';
UPDATE users SET phone_number = '555-0405' WHERE username = 'dave';
UPDATE users SET hire_date = '2023-04-01' WHERE username = 'dave';
UPDATE users SET office_location = 'San Francisco' WHERE username = 'dave';
UPDATE tasks SET priority = 1 WHERE id = 3;
UPDATE projects SET description = 'Archived Migration' WHERE id = 1;
UPDATE departments SET name = 'Support Operations' WHERE code = 'SPT';
UPDATE users SET bio = 'Support Ops' WHERE username = 'charlie';
UPDATE tasks SET due_date = '2024-01-03' WHERE id = 2;
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE departments SET budget = 47000.00 WHERE code = 'SPT';
UPDATE users SET phone_number = '555-0305' WHERE username = 'charlie';
UPDATE users SET hire_date = '2022-03-01' WHERE username = 'charlie';
UPDATE users SET office_location = 'Berlin' WHERE username = 'charlie';
UPDATE tasks SET priority = 2 WHERE id = 3;
UPDATE projects SET archived = TRUE WHERE id = 1