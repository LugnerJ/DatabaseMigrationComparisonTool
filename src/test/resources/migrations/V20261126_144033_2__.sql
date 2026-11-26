DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON tasks TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, INSERT ON task_comments TO intern_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 90000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2021-03-22', 75000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2019-11-10', 85000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Evans', 'diana.evans@corp.com', '2022-06-01', 60000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Edward', 'Franklin', 'edward.franklin@corp.com', '2023-01-05', 55000, 5);

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Beta', '2023-02-01', '2024-02-01', 2, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Gamma', '2023-03-01', '2023-06-01', 3, 3);

INSERT INTO tasks (project_id, title, description, status, due_date, estimated_hours) VALUES (1, 'Setup DB', 'Initialize database schema', 'Completed', '2023-01-15', 10);
INSERT INTO tasks (project_id, title, description, status, due_date, estimated_hours) VALUES (1, 'API Design', 'Define REST endpoints', 'In Progress', '2023-02-15', 40);
INSERT INTO tasks (project_id, title, description, status, due_date, estimated_hours) VALUES (2, 'UI Mockups', 'Create wireframes', 'Pending', '2023-03-15', 20);
INSERT INTO tasks (project_id, title, description, status, due_date, estimated_hours) VALUES (3, 'Campaign Research', 'Analyze market trends', 'In Progress', '2023-04-01', 50);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Database migration completed successfully.', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Working on the authentication endpoints.', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Waiting for design assets.', 3);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Initial research document attached.', 3);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 3, 'Marketing Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 2, 'Design Associate');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 2, 'QA Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);