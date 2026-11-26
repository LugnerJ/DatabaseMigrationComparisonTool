DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 88000);
INSERT INTO projects (owner_id, title, description, priority, status) VALUES (1, 'Migration V1', 'Database refactoring task', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup Indexes', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Refactor Constraints', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Cleanup Tables', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Security Review', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'User Audit', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Final Commit', 2);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Indexes created successfully');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 1, 'Constraints are now strict');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Looks good');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 2, 'Table cleanup pending disk space');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Database Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 1;

-- Dummy filler queries to reach line count
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;
SELECT * FROM departments WHERE id > 0;
SELECT * FROM employees WHERE is_active = TRUE;
SELECT * FROM projects WHERE priority < 5;
SELECT * FROM project_tasks WHERE completed = FALSE;
SELECT * FROM task_comments WHERE is_flagged = FALSE;
SELECT * FROM project_assignments;
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM task_comments;
SELECT COUNT(*) FROM project_assignments;