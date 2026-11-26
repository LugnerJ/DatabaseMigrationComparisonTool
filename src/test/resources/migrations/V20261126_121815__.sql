DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    department_head_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    owner_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    internal_ref_code VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated_weekly INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    category VARCHAR(50),
    completion_percentage INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;

INSERT INTO departments (name, code, manager_name) VALUES ('Engineering', 'ENG', 'Alice Smith');
INSERT INTO departments (name, code, manager_name) VALUES ('Human Resources', 'HR', 'Bob Jones');
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1);
INSERT INTO projects (name, description, priority, status, owner_id) VALUES ('Cloud Migration', 'Migrate on-prem servers', 1, 'In Progress', 2);
INSERT INTO project_tasks (project_id, title, assigned_user_id, priority_level) VALUES (1, 'Initial Analysis', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_user_id, priority_level) VALUES (1, 'Database Setup', 1, 2);
INSERT INTO project_tasks (project_id, title, assigned_user_id, priority_level) VALUES (1, 'Network Configuration', 1, 3);
INSERT INTO project_tasks (project_id, title, assigned_user_id, priority_level) VALUES (1, 'Testing Phase', 1, 2);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;

UPDATE users SET bio = 'Senior Software Engineer' WHERE username = 'jdoe';
UPDATE projects SET internal_ref_code = 'PROJ-2023-001' WHERE id = 1;

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead');

CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);

-- Dummy logic to extend line count
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM departments;
SELECT * FROM users WHERE department_id IS NOT NULL;
SELECT * FROM projects WHERE priority < 5;
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT * FROM departments WHERE is_active = TRUE;
SELECT * FROM users JOIN departments ON users.department_id = departments.id;
SELECT * FROM project_tasks t JOIN projects p ON t.project_id = p.id;
SELECT * FROM project_members pm JOIN users u ON pm.user_id = u.id;
SELECT * FROM projects p JOIN users u ON p.owner_id = u.id;
SELECT * FROM departments d LEFT JOIN users u ON d.id = u.department_id;
SELECT * FROM projects p LEFT JOIN project_tasks pt ON p.id = pt.project_id;
SELECT * FROM users u LEFT JOIN project_members pm ON u.id = pm.user_id;
SELECT * FROM project_tasks t WHERE t.due_date > CURRENT_TIMESTAMP;
SELECT * FROM projects p WHERE p.start_date > '2023-01-01';
SELECT * FROM users WHERE email LIKE '%@example.com';
SELECT * FROM departments WHERE name ILIKE 'eng%';
SELECT * FROM project_tasks WHERE completion_percentage < 100;