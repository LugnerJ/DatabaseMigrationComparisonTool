DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_service;

CREATE USER migration_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 98000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 3, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, 85000);

INSERT INTO projects (project_name, start_date, priority_level, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, priority_level, status) VALUES ('AI Research', '2023-03-15', 2, 'Planning');
INSERT INTO projects (project_name, start_date, priority_level, status) VALUES ('New Website', '2023-06-01', 3, 'In Progress');
INSERT INTO projects (project_name, start_date, priority_level, status) VALUES ('Security Audit', '2023-09-10', 1, 'Completed');
INSERT INTO projects (project_name, start_date, priority_level, status) VALUES ('Data Pipeline', '2023-11-20', 2, 'In Progress');

INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (1, 1, 'Setup Kubernetes cluster', '2023-12-01');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (1, 2, 'Migrate databases', '2023-12-15');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (2, 2, 'Review research papers', '2024-01-10');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (3, 4, 'Design mockup', '2023-12-20');
INSERT INTO tasks (project_id, assigned_to, task_description, due_date) VALUES (5, 1, 'Integrate APIs', '2024-02-01');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup looks good', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Waiting for security approval', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Schema migration started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Papers are insightful', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Need to update font styles', 4);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_service;
GRANT INSERT, UPDATE ON departments TO migration_service;
GRANT INSERT, UPDATE ON employees TO migration_service;
GRANT INSERT, UPDATE ON projects TO migration_service;
GRANT INSERT, UPDATE ON tasks TO migration_service;
GRANT INSERT, UPDATE ON task_comments TO migration_service;
GRANT INSERT, UPDATE ON project_assignments TO migration_service;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;