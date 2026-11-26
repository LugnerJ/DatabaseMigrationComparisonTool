DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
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
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO junior_developer_user;
GRANT SELECT ON employees TO junior_developer_user;
GRANT SELECT ON projects TO junior_developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO junior_developer_user;
GRANT SELECT, INSERT ON task_comments TO junior_developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane@example.com', '2021-03-22', 95000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Alpha Project', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO tasks (project_id, title, description, priority, due_date, is_completed) VALUES (1, 'Database Migration', 'Migrate the legacy schema to PostgreSQL 16', 1, '2023-11-01', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_department_name ON departments(name);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_assignments_emp_id ON project_assignments(employee_id);

INSERT INTO departments (name, location, budget, contact_email) VALUES ('Marketing', 'Building C', 200000.00, 'marketing@company.com');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Alice', 'Brown', 'alice@example.com', '2022-06-01', 75000, 2, '555-0101');
INSERT INTO tasks (project_id, title, description, priority, due_date, estimated_hours) VALUES (1, 'Documentation', 'Write the technical documentation', 2, '2023-10-15', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Started working on the schema changes');
INSERT INTO project_assignments (project_id, employee_id, role, joined_date) VALUES (1, 1, 'Project Manager', '2023-01-01');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';

DELETE FROM task_comments WHERE comment_text = 'None';
DELETE FROM project_assignments WHERE role = 'Intern';