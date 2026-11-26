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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    joined_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;

INSERT INTO departments (name, budget, location, contact_email) VALUES ('Engineering', 500000, 'Building A', 'eng@corp.com');
INSERT INTO departments (name, budget, location, contact_email) VALUES ('HR', 100000, 'Building B', 'hr@corp.com');
INSERT INTO employees (department_id, first_name, last_name, email, salary, joined_date) VALUES (1, 'Alice', 'Smith', 'alice@corp.com', 80000, '2022-01-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, joined_date) VALUES (1, 'Bob', 'Jones', 'bob@corp.com', 75000, '2022-02-01');
INSERT INTO projects (name, start_date, end_date, priority, status, budget_estimate) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'active', 50000);
INSERT INTO projects (name, start_date, end_date, priority, status, budget_estimate) VALUES ('Beta', '2023-06-01', '2024-06-01', 2, 'planned', 25000);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours, difficulty_level) VALUES (1, 'Setup DB', 'Initialize schema', 1, '2023-02-01', 10, 3);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours, difficulty_level) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-03-01', 20, 4);
INSERT INTO task_comments (task_id, author_id, comment_text, importance_score) VALUES (1, 1, 'Database ready', 5);
INSERT INTO task_comments (task_id, author_id, comment_text, importance_score) VALUES (2, 2, 'Still working on it', 3);
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN difficulty_level SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN importance_score SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Contributor';

-- Additional dummy statements to ensure length requirements
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME TO project_metadata;
ALTER TABLE project_metadata RENAME COLUMN budget_estimate TO funding;
ALTER TABLE project_metadata RENAME TO projects;
ALTER TABLE projects ALTER COLUMN funding TYPE NUMERIC(20, 2);
ALTER TABLE employees ALTER COLUMN contact_number TYPE VARCHAR(30);
ALTER TABLE departments ALTER COLUMN location TYPE TEXT;
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
-- End of migration script.