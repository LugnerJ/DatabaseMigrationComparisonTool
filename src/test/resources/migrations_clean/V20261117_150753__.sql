DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    office_location TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INTEGER REFERENCES employees(id),
    effort_estimate INTEGER,
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('Engineering', 500000.00, 'ENG-001', 'Building A');
INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('HR', 100000.00, 'HR-001', 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 95000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-15', 85000, 'Senior Developer');
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Migration Project', '2023-01-01', 'in-progress', 1);
INSERT INTO tasks (project_id, title, description, effort_estimate) VALUES (1, 'Setup DB', 'Initialize the database schema', 20);
INSERT INTO tasks (project_id, title, description, effort_estimate) VALUES (1, 'Configure Roles', 'Setup app_read_user permissions', 5);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = (SELECT id FROM departments WHERE name = 'Engineering');
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Database schema created successfully.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Permissions granted to read user.', 1);

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Backend');

ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tag_label VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20) DEFAULT 'normal';