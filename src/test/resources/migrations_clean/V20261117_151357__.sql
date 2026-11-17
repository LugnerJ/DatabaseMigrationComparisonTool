DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT, UPDATE(salary) ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE(actual_hours) ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

INSERT INTO departments (dept_id, dept_name, location, budget, contact_email) VALUES (1, 'Engineering', 'Building A', 500000.00, 'eng@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, contact_email) VALUES (2, 'Sales', 'Building B', 250000.00, 'sales@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, contact_email) VALUES (3, 'HR', 'Building C', 100000.00, 'hr@company.com');
INSERT INTO departments (dept_id, dept_name, location, budget, contact_email) VALUES (4, 'Marketing', 'Building A', 150000.00, 'marketing@company.com');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, phone_number, address) VALUES (1, 1, 'John', 'Doe', 'jdoe@company.com', 85000, '555-0101', '123 Main St');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, phone_number, address) VALUES (2, 1, 'Jane', 'Smith', 'jsmith@company.com', 92000, '555-0102', '456 Oak St');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, phone_number, address) VALUES (3, 2, 'Alice', 'Johnson', 'ajohnson@company.com', 70000, '555-0103', '789 Pine St');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, phone_number, address) VALUES (4, 3, 'Bob', 'Brown', 'bbrown@company.com', 65000, '555-0104', '321 Elm St');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, manager_id, internal_code) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 'active', 1, 'P-001');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, manager_id, internal_code) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 2, 'planned', 2, 'P-002');

INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, severity_level) VALUES (1, 1, 1, 'Setup DB', 'Initialize migration', '2023-02-01', 10, 8, 'High');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, severity_level) VALUES (2, 1, 2, 'UI Design', 'Create wireframes', '2023-03-01', 20, 15, 'Medium');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, severity_level) VALUES (3, 2, 3, 'Market Research', 'Competitor analysis', '2023-07-01', 40, 0, 'Low');

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 1, 'DB migration completed successfully.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1, 2, 'Reviewing the schema now.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 2, 1, 'Need more resources for UI design.');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2, 1, 2, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (3, 2, 3, 'Analyst');

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_emp ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_proj_code ON projects(internal_code);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_assignments_emp ON project_assignments(emp_id);

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET severity_level = 'Critical' WHERE estimated_hours > 30;
UPDATE projects SET status = 'in-progress' WHERE start_date < CURRENT_DATE AND end_date > CURRENT_DATE;

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments;