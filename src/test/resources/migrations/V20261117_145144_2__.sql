DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building B', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 2, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4, 88000.00);

INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', '2024-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Web Redesign', 'Update company website', '2024-02-01', 2, 2);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('SEO Campaign', 'Improve organic reach', '2024-03-01', 3, 3);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Audit Servers', 1, 20.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 2, 40.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 3, 30.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Keyword Research', 3, 15.00);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started audit process');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Found some legacy hardware');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pending network approval');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Drafting initial sketches');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 15000.00 WHERE id = 3;

UPDATE tasks SET difficulty_level = 3 WHERE project_id = 1;
UPDATE tasks SET difficulty_level = 2 WHERE project_id = 2;
UPDATE tasks SET difficulty_level = 1 WHERE project_id = 3;

UPDATE departments SET division = 'Operations' WHERE id = 1;
UPDATE departments SET division = 'Human Capital' WHERE id = 2;
UPDATE departments SET division = 'Sales' WHERE id = 3;
UPDATE departments SET division = 'Financial Ops' WHERE id = 4;
UPDATE departments SET division = 'Legal Ops' WHERE id = 5;

UPDATE project_assignments SET allocation_percentage = 100 WHERE project_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE project_id = 2;
UPDATE project_assignments SET allocation_percentage = 25 WHERE project_id = 3;

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_task_comments_author ON task_comments(author_id);
CREATE INDEX idx_project_assignments_role ON project_assignments(role);