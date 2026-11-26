DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200),
    description TEXT,
    priority SMALLINT,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (department_name, budget, location_city) VALUES ('Engineering', 500000.00, 'Berlin');
INSERT INTO departments (department_name, budget, location_city) VALUES ('Human Resources', 100000.00, 'Munich');
INSERT INTO departments (department_name, budget, location_city) VALUES ('Sales', 250000.00, 'Hamburg');
INSERT INTO departments (department_name, budget, location_city) VALUES ('Marketing', 150000.00, 'Berlin');
INSERT INTO departments (department_name, budget, location_city) VALUES ('Research', 800000.00, 'Stuttgart');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 82000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, '2022-07-12', 55000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, '2023-01-10', 58000);

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2023-05-01', '2024-05-01', 1, 'active');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Hiring Drive', '2023-09-01', '2023-12-01', 2, 'completed');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Market Expansion', '2024-01-01', '2024-12-31', 3, 'planned');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Social Media Campaign', '2024-02-01', '2024-06-01', 4, 'active');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('AI Research', '2024-03-01', '2025-03-01', 5, 'active');

INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 1, 'Database Setup', 'Initialize production cluster', 1, '2023-06-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Load Balancer', 'Configure nginx', 2, '2023-06-15');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (2, 3, 'Post Job Ads', 'Publish on LinkedIn', 1, '2023-09-10');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (3, 4, 'Regional Analysis', 'Study Southern markets', 3, '2024-03-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (4, 5, 'Banner Design', 'Update assets', 2, '2024-03-15');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Waiting for hardware specs.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Specs received, proceeding.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Initial tests failed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Too many applicants.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Design approved by lead.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 1, 'Lead Architect', '2023-05-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 2, 'DevOps Engineer', '2023-05-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (2, 3, 'HR Coordinator', '2023-09-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (3, 4, 'Sales Rep', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (4, 5, 'Graphic Designer', '2024-02-01');