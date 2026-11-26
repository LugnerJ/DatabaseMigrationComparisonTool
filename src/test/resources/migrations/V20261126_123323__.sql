DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_hours INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_teams TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_teams TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Tokyo', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'San Francisco', 750000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-06-10', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Alpha', 'Core System Upgrade', 'In Progress', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Beta', 'Market Expansion', 'Planned', 2);
INSERT INTO projects (title, description, status, priority) VALUES ('Gamma', 'Employee Portal', 'Review', 3);
INSERT INTO project_tasks (project_id, title, details, completion_percentage) VALUES (1, 'Database Migration', 'Migrate DB to PG16', 50);
INSERT INTO project_tasks (project_id, title, details, completion_percentage) VALUES (1, 'Auth Module', 'Implement OAuth', 20);
INSERT INTO project_tasks (project_id, title, details, completion_percentage) VALUES (2, 'Campaign Plan', 'Define strategy', 10);
INSERT INTO project_tasks (project_id, title, details, completion_percentage) VALUES (3, 'UI Design', 'Create wireframes', 80);
INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 1, 'Migration started successfully.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 3, 'Checking compatibility.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (2, 1, 'Waiting for API docs.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (3, 2, 'Marketing team ready.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (4, 1, 'UI looks great.');
INSERT INTO project_assignments (project_id, employee_id, allocation_hours) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, employee_id, allocation_hours) VALUES (1, 3, 20);
INSERT INTO project_assignments (project_id, employee_id, allocation_hours) VALUES (2, 2, 30);
INSERT INTO project_assignments (project_id, employee_id, allocation_hours) VALUES (3, 3, 10);
INSERT INTO project_assignments (project_id, employee_id, allocation_hours) VALUES (3, 1, 5)