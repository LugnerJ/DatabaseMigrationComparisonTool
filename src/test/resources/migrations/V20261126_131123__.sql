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
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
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
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    estimated_hours INT,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('HR', 'Austin', 150000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Finance', 'Boston', 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 1, 105000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-06-10', 2, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', '2018-11-05', 3, 90000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2022-02-20', 4, 75000);

INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Apollo', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Zeus', '2023-02-01', 'Planning', 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Hercules', '2023-03-01', 'Completed', 1);

INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Database Schema', 'Design core tables', 1, 40);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'API Setup', 'Initialize REST framework', 2, 30);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Brand Identity', 'Update logo and colors', 1, 20);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Data Migration', 'Move legacy data to cloud', 3, 60);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Market Research', 'Competitor analysis', 2, 25);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting on the schema migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Looks good, please proceed.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need to define auth tokens.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Sales Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'System Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN assigned_to_employee_id INT;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN created_by_id INT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;