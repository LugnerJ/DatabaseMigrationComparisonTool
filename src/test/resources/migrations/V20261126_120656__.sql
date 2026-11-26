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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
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
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, '2019-11-05', 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', 4, '2022-06-10', 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 5, '2020-08-30', 'Financial Analyst');

INSERT INTO projects (project_name, description, start_date, status, department_id) VALUES ('Apollo', 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_name, description, start_date, status, department_id) VALUES ('Zeus', 'Internal API Revamp', '2023-02-15', 'Active', 1);
INSERT INTO projects (project_name, description, start_date, status, department_id) VALUES ('MarketExpansion', 'New Territory Launch', '2023-03-01', 'Planned', 3);

INSERT INTO tasks (project_id, title, details, assigned_to, priority) VALUES (1, 'Setup Terraform', 'Deploy AWS infra', 2, 1);
INSERT INTO tasks (project_id, title, details, assigned_to, priority) VALUES (1, 'Data Migration', 'Sync RDS instances', 1, 2);
INSERT INTO tasks (project_id, title, details, assigned_to, priority) VALUES (2, 'Define Schema', 'Create core tables', 2, 1);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Provisioning started.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for production access.', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Main Contributor');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN email_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);