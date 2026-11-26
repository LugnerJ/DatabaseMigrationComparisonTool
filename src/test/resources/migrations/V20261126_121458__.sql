DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_employees (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    rel_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    project_id INT REFERENCES projects(project_id),
    role VARCHAR(50),
    hours_allocated INT
);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE department_employees ADD COLUMN position_title VARCHAR(100);

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'HQ');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'Remote');
INSERT INTO users (username, email) VALUES ('alice', 'alice@example.com');
INSERT INTO users (username, email) VALUES ('bob', 'bob@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Alice', 'Smith');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Bob', 'Jones');
INSERT INTO department_employees (user_id, dept_id, salary) VALUES (1, 1, 90000.00);
INSERT INTO department_employees (user_id, dept_id, salary) VALUES (2, 2, 75000.00);
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Project', 'Active', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Setup DB', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Optimize Queries', 2);
INSERT INTO project_assignments (user_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (2, 1, 'Dev');

INSERT INTO users (username, email) VALUES ('charlie', 'charlie@example.com');
INSERT INTO users (username, email) VALUES ('david', 'david@example.com');
INSERT INTO users (username, email) VALUES ('eve', 'eve@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Charlie', 'Brown');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'David', 'Miller');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Eve', 'Davis');
INSERT INTO department_employees (user_id, dept_id, salary) VALUES (3, 1, 95000.00);
INSERT INTO department_employees (user_id, dept_id, salary) VALUES (4, 2, 80000.00);
INSERT INTO department_employees (user_id, dept_id, salary) VALUES (5, 1, 88000.00);
INSERT INTO projects (project_name, status, priority) VALUES ('UI Refresh', 'Planned', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Design Mockups', 3);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Implement CSS', 4);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Refactor Components', 5);
INSERT INTO project_assignments (user_id, project_id, role) VALUES (3, 2, 'Designer');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (4, 2, 'Developer');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (5, 2, 'Lead');