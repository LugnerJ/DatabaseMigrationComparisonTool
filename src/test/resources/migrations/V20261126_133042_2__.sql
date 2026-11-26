DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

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

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Product', 'Remote', 300000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-01', 'Lead Dev', 120000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2022-02-15', 'UI Designer', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, '2023-03-10', 'Junior Dev', 80000);

INSERT INTO projects (name, start_date, department_id, priority, description) VALUES ('Cloud Migration', '2023-06-01', 1, 1, 'Migrate servers to AWS');
INSERT INTO projects (name, start_date, department_id, priority, description) VALUES ('Mobile App Redesign', '2023-07-01', 2, 2, 'Revamp user interface');

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, status) VALUES (1, 'Setup VPC', 1, '2023-06-15', 20, 'In Progress');
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, status) VALUES (1, 'Configure Load Balancers', 3, '2023-06-20', 15, 'Pending');
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, status) VALUES (2, 'Design Login Flow', 2, '2023-07-15', 30, 'Backlog');

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 3, 'Waiting for network access');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'UI Designer');

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_dept ON projects(department_id);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'PRD-01' WHERE department_id = 3;
UPDATE projects SET is_completed = FALSE WHERE project_id = 1;
UPDATE projects SET is_completed = FALSE WHERE project_id = 2;
UPDATE tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE tasks SET priority_level = 3 WHERE task_id = 3;