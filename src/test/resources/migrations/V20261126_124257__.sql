DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE,
    owner_id INT REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(id),
    status VARCHAR(50),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    employee_id INT REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;
GRANT SELECT ON task_comments TO project_viewer;
GRANT SELECT ON project_assignments TO project_viewer;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percentage INT DEFAULT 100;

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Operations', 'OPS', 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2019-03-10', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2022-07-20', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-11', 4);

INSERT INTO projects (name, status, priority, owner_id) VALUES ('Alpha', 'Active', 1, 1);
INSERT INTO projects (name, status, priority, owner_id) VALUES ('Beta', 'Pending', 2, 2);
INSERT INTO projects (name, status, priority, owner_id) VALUES ('Gamma', 'Planning', 3, 3);
INSERT INTO projects (name, status, priority, owner_id) VALUES ('Delta', 'Completed', 1, 4);
INSERT INTO projects (name, status, priority, owner_id) VALUES ('Epsilon', 'Active', 2, 5);

INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Initial Setup', 'Done', 1);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Core Architecture', 'In Progress', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (2, 'Design Phase', 'Pending', 3);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (3, 'Research', 'Active', 4);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (4, 'Documentation', 'Done', 5);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Completed successfully');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Still working on modules');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 3, 'Waiting for budget approval');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (4, 4, 'Need more resources');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 5, 'Final review signed off');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Marketing Specialist');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Sales Lead');