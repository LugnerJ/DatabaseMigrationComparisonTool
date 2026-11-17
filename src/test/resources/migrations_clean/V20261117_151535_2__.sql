DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_location VARCHAR(100),
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_type VARCHAR(50),
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assignment_start DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, department_code) VALUES ('Engineering', 500000, 'ENG');
INSERT INTO departments (name, budget, department_code) VALUES ('Research', 250000, 'RES');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 95000);

INSERT INTO projects (title, status, priority, estimated_hours) VALUES ('Migration Alpha', 'IN_PROGRESS', 1, 120);
INSERT INTO projects (title, status, priority, estimated_hours) VALUES ('Security Patch', 'PLANNING', 2, 40);

INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Schema Design', 5);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Data Mapping', 8);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial thoughts on design');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good to me');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Dev');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);

INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 85000, 'Marie');
INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Bob', 'White', 'bob@example.com', 2, 88000, 'James');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND complexity_score < 6;

DELETE FROM task_comments WHERE id = 2;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);

INSERT INTO project_tasks (project_id, title, complexity_score, priority_level) VALUES (2, 'Hardening Server', 10, 'HIGH');
INSERT INTO project_tasks (project_id, title, complexity_score, priority_level) VALUES (2, 'Log Rotation', 3, 'LOW');

UPDATE projects SET classification = 'CONFIDENTIAL' WHERE id = 1;
UPDATE departments SET internal_phone = '555-0101' WHERE department_code = 'ENG';

ALTER TABLE employees DROP COLUMN address_line1;
ALTER TABLE employees DROP COLUMN city;
ALTER TABLE employees DROP COLUMN postal_code;

COMMIT;