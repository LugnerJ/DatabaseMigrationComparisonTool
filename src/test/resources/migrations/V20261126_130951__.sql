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
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    body TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT INSERT ON tasks, task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 1000000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 1500000, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@example.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Williams', 'alice.w@example.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.b@example.com', 4, 80000);

INSERT INTO projects (title, start_date, department_id, priority) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (title, start_date, department_id, priority) VALUES ('Mobile App', '2023-02-01', 1, 2);
INSERT INTO projects (title, start_date, department_id, priority) VALUES ('Q1 Campaign', '2023-03-01', 2, 1);
INSERT INTO projects (title, start_date, department_id, priority) VALUES ('Staffing Audit', '2023-04-01', 3, 3);
INSERT INTO projects (title, start_date, department_id, priority) VALUES ('Global Expansion', '2023-05-01', 4, 1);

INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Refactor Auth Module', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Update API Docs', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Design UI', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (3, 'Copywriting', 3);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (4, 'Update Policies', 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);