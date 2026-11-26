DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INT REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users(id),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON users TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, description, location) VALUES ('Engineering', 500000.00, 'Software Development', 'Building A');
INSERT INTO departments (name, budget, description, location) VALUES ('Human Resources', 100000.00, 'Employee Relations', 'Building B');
INSERT INTO departments (name, budget, description, location) VALUES ('Marketing', 250000.00, 'Advertising', 'Building C');
INSERT INTO departments (name, budget, description, location) VALUES ('Finance', 300000.00, 'Accounting', 'Building D');
INSERT INTO departments (name, budget, description, location) VALUES ('Operations', 400000.00, 'Logistics', 'Building E');

INSERT INTO users (username, email, password_hash, first_name, last_name, department_id) VALUES ('alice_eng', 'alice@company.com', 'hash1', 'Alice', 'Engineer', 1);
INSERT INTO users (username, email, password_hash, first_name, last_name, department_id) VALUES ('bob_hr', 'bob@company.com', 'hash2', 'Bob', 'HR', 2);
INSERT INTO users (username, email, password_hash, first_name, last_name, department_id) VALUES ('charlie_mkt', 'charlie@company.com', 'hash3', 'Charlie', 'Marketer', 3);
INSERT INTO users (username, email, password_hash, first_name, last_name, department_id) VALUES ('dave_fin', 'dave@company.com', 'hash4', 'Dave', 'Finance', 4);
INSERT INTO users (username, email, password_hash, first_name, last_name, department_id) VALUES ('eve_ops', 'eve@company.com', 'hash5', 'Eve', 'Ops', 5);

INSERT INTO projects (name, start_date, end_date, budget, status, owner_id) VALUES ('Apollo', '2023-01-01', '2023-12-31', 100000.00, 'Active', 1);
INSERT INTO projects (name, start_date, end_date, budget, status, owner_id) VALUES ('Zeus', '2023-02-01', '2023-11-30', 150000.00, 'Planning', 2);
INSERT INTO projects (name, start_date, end_date, budget, status, owner_id) VALUES ('Thor', '2023-03-01', '2023-10-31', 200000.00, 'Active', 3);
INSERT INTO projects (name, start_date, end_date, budget, status, owner_id) VALUES ('Odin', '2023-04-01', '2024-01-31', 50000.00, 'Completed', 4);
INSERT INTO projects (name, start_date, end_date, budget, status, owner_id) VALUES ('Loki', '2023-05-01', '2024-05-01', 75000.00, 'Active', 5);

INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'Design DB', 'Create schema', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (1, 'API Dev', 'Build endpoints', 2, 'Pending', 1);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (2, 'Draft Policy', 'HR guidelines', 1, 'Completed', 2);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (3, 'Launch Ad', 'Social Media', 3, 'Pending', 3);
INSERT INTO project_tasks (project_id, title, description, priority, status, assigned_to) VALUES (4, 'Quarterly Report', 'Financial audit', 2, 'Completed', 4);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;

UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE users SET phone_number = '555-0102' WHERE id = 2;
UPDATE users SET phone_number = '555-0103' WHERE id = 3;
UPDATE users SET phone_number = '555-0104' WHERE id = 4;
UPDATE users SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
UPDATE projects SET priority_level = 3 WHERE id = 3;
UPDATE projects SET priority_level = 4 WHERE id = 4;
UPDATE projects SET priority_level = 5 WHERE id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE id = 3;
UPDATE departments SET internal_code = 'FIN-01' WHERE id = 4;
UPDATE departments SET internal_code = 'OPS-01' WHERE id = 5;

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 20 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 0 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 100, actual_hours = 0 WHERE id = 4;
UPDATE project_tasks SET estimated_hours = 60, actual_hours = 10 WHERE id = 5;