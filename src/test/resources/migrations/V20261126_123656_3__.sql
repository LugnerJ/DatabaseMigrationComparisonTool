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
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Design', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Seattle');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 1, 105000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2021-06-10', 2, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2022-09-01', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', '2020-11-12', 4, 80000);

INSERT INTO projects (project_name, start_date, deadline, status, department_id) VALUES ('Alpha Phase', '2023-01-01', '2023-06-01', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, deadline, status, department_id) VALUES ('Beta Release', '2023-07-01', '2023-12-31', 'Planned', 1);
INSERT INTO projects (project_name, start_date, deadline, status, department_id) VALUES ('Creative Overhaul', '2023-02-15', '2023-08-15', 'Active', 2);
INSERT INTO projects (project_name, start_date, deadline, status, department_id) VALUES ('Market Expansion', '2023-03-01', '2023-09-01', 'Active', 3);
INSERT INTO projects (project_name, start_date, deadline, status, department_id) VALUES ('Sales Automation', '2023-04-10', '2023-10-10', 'Planned', 4);

INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours) VALUES (1, 1, 'Database schema design', 1, 40);
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours) VALUES (1, 2, 'API implementation', 1, 80);
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours) VALUES (2, 2, 'Load testing', 2, 20);
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours) VALUES (3, 3, 'Create mockups', 2, 50);
INSERT INTO tasks (project_id, assigned_to, task_description, priority, estimated_hours) VALUES (4, 4, 'Competitor analysis', 3, 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_id INT;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_line VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocated_hours INT;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN status_update TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachments_url TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_id INT;