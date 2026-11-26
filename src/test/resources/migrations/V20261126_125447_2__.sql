DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON tasks TO staff_member;
GRANT INSERT, SELECT ON task_comments TO staff_member;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'David', 'Davis', 'david@company.com', '2022-01-05', 72000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Eve', 'Evans', 'eve@company.com', '2023-02-20', 70000);

INSERT INTO projects (name, start_date, status, priority) VALUES ('Migration Alpha', '2024-01-01', 'In Progress', 1);
INSERT INTO projects (name, start_date, status, priority) VALUES ('Web Redesign', '2024-02-01', 'Planning', 2);
INSERT INTO projects (name, start_date, status, priority) VALUES ('Mobile App', '2024-03-01', 'Backlog', 3);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'API Auth', 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 5, 120);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Pending review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Starting on JWT implementation');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Waiting for feedback from stakeholders');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 5, 'UI/UX Designer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 3, 'Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50)