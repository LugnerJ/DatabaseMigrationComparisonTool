DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_id INTEGER REFERENCES roles(role_id)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    hired_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON roles TO project_manager;

GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;

INSERT INTO roles (role_id, role_name, access_level) VALUES (1, 'Admin', 10);
INSERT INTO roles (role_id, role_name, access_level) VALUES (2, 'Manager', 5);
INSERT INTO roles (role_id, role_name, access_level) VALUES (3, 'Developer', 2);

INSERT INTO users (user_id, username, email, role_id) VALUES (1, 'admin_user', 'admin@corp.com', 1);
INSERT INTO users (user_id, username, email, role_id) VALUES (2, 'mgr_user', 'mgr@corp.com', 2);
INSERT INTO users (user_id, username, email, role_id) VALUES (3, 'dev_user_01', 'dev01@corp.com', 3);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);

INSERT INTO department_staff (staff_id, dept_id, user_id, hired_date) VALUES (1, 1, 3, '2023-01-01');
INSERT INTO department_staff (staff_id, dept_id, user_id, hired_date) VALUES (2, 1, 2, '2022-06-15');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (1, 'Alpha', '2024-01-01', '2024-12-31', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (2, 'Beta', '2024-02-01', '2024-06-01', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 1, 40.5);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (2, 1, 'API Design', 2, 80.0);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (3, 2, 'Frontend Mockups', 3, 20.0);

INSERT INTO project_assignments (assignment_id, task_id, user_id) VALUES (1, 1, 3);
INSERT INTO project_assignments (assignment_id, task_id, user_id) VALUES (2, 2, 3);
INSERT INTO project_assignments (assignment_id, task_id, user_id) VALUES (3, 3, 3);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE roles ADD COLUMN description VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE departments ADD COLUMN head_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_worked NUMERIC(10,2) DEFAULT 0.0;