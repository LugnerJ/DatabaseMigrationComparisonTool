DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON projects TO developer;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'HQ-01', 500000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'HQ-02', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Setup Schemas', 'Create initial DDL scripts', 1, '2023-05-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Optimize Indexes', 'Review query execution plans', 2, '2023-06-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 1, 'User Roles', 'Define permissions and access', 1, '2023-05-15');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Working on table structures.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Make sure to analyze slow queries.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN author_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_DATE;

COMMENT ON TABLE departments IS 'Stores information about organizational departments.';
COMMENT ON TABLE employees IS 'Contains details of all staff members.';
COMMENT ON TABLE projects IS 'List of active and archived projects.';
COMMENT ON TABLE tasks IS 'Individual items required to complete projects.';
COMMENT ON TABLE task_comments IS 'Communication thread for specific tasks.';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to projects.';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_task_due ON tasks(due_date);