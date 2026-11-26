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
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    budget_limit INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INT,
    status VARCHAR(20),
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000, 101);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000, 102);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000, 103);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000, 104);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Legal', 200000, 105);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', '2019-03-22', 1, 88000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2021-06-10', 2, 72000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Diana', 'Prince', 'diana@example.com', '2018-11-05', 3, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Edward', 'Norton', 'ed@example.com', '2022-02-20', 1, 92000);

INSERT INTO projects (project_name, start_date, end_date, budget_limit, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, budget_limit, manager_id) VALUES ('Beta', '2023-02-01', '2024-02-01', 150000, 2);
INSERT INTO projects (project_name, start_date, end_date, budget_limit, manager_id) VALUES ('Gamma', '2023-03-01', '2023-09-01', 80000, 3);
INSERT INTO projects (project_name, start_date, end_date, budget_limit, manager_id) VALUES ('Delta', '2023-04-01', '2024-04-01', 200000, 5);
INSERT INTO projects (project_name, start_date, end_date, budget_limit, manager_id) VALUES ('Epsilon', '2023-05-01', '2023-12-01', 50000, 1);

INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours) VALUES (1, 'Setup DB', 'Initialize database schema', 1, 'In Progress', 10);
INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours) VALUES (1, 'API Design', 'Design REST endpoints', 2, 'Open', 20);
INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours) VALUES (2, 'Market Research', 'Gather user feedback', 1, 'Completed', 40);
INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours) VALUES (3, 'Hiring', 'Interview candidates', 3, 'Open', 15);
INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours) VALUES (4, 'Compliance Check', 'Review legal requirements', 2, 'Open', 30);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Support Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 5, 'Legal Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'Developer';
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;