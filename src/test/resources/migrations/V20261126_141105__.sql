DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority SMALLINT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    commenter_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON departments TO junior_developer_user;
GRANT SELECT ON employees TO junior_developer_user;
GRANT SELECT, UPDATE ON tasks TO junior_developer_user;
GRANT INSERT ON task_comments TO junior_developer_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-05-15', 70000, 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', 'active', 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, 2, '2023-02-01');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Migrate DB', 'Move production data', 1, 2, '2023-03-01');
INSERT INTO task_comments (task_id, content, commenter_id) VALUES (1, 'Started working on VPC', 2);
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 65000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-07-01', 80000, 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Q3 Campaign', '2023-07-01', 'planned', 3);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
DELETE FROM task_comments WHERE comment_id = 1;
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
COMMIT;