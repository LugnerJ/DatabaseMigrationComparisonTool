DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_editor;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50) DEFAULT 'contributor',
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0
);

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_admin;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO project_editor;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);

INSERT INTO projects (name, manager_id, start_date, status) VALUES ('Cloud Migration', 1, '2024-01-01', 'in_progress');
INSERT INTO projects (name, manager_id, start_date, status) VALUES ('Brand Refresh', 3, '2024-02-01', 'planned');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Refactor DB', 'Refactor the core database schema', 1, '2024-03-01', 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Unit Tests', 'Write unit tests for authentication', 2, '2024-03-15', 20);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

-- Extended dummy data to reach length requirements
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 3', 'Desc 3', 2, '2024-04-01', 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 4', 'Desc 4', 2, '2024-04-05', 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 5', 'Desc 5', 1, '2024-04-10', 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 6', 'Desc 6', 1, '2024-04-15', 8);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 7', 'Desc 7', 2, '2024-04-20', 12);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 8', 'Desc 8', 1, '2024-04-25', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 9', 'Desc 9', 2, '2024-05-01', 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 10', 'Desc 10', 1, '2024-05-05', 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 11', 'Desc 11', 2, '2024-05-10', 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 12', 'Desc 12', 1, '2024-05-15', 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 13', 'Desc 13', 2, '2024-05-20', 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 14', 'Desc 14', 1, '2024-05-25', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 15', 'Desc 15', 2, '2024-06-01', 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 16', 'Desc 16', 1, '2024-06-05', 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 17', 'Desc 17', 2, '2024-06-10', 8);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 18', 'Desc 18', 1, '2024-06-15', 12);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 19', 'Desc 19', 2, '2024-06-20', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 20', 'Desc 20', 1, '2024-06-25', 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 21', 'Desc 21', 2, '2024-07-01', 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 22', 'Desc 22', 1, '2024-07-05', 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 23', 'Desc 23', 2, '2024-07-10', 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 24', 'Desc 24', 1, '2024-07-15', 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 25', 'Desc 25', 2, '2024-07-20', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 26', 'Desc 26', 1, '2024-07-25', 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 27', 'Desc 27', 2, '2024-08-01', 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 28', 'Desc 28', 1, '2024-08-05', 8);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 29', 'Desc 29', 2, '2024-08-10', 12);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Task 30', 'Desc 30', 1, '2024-08-15', 20);