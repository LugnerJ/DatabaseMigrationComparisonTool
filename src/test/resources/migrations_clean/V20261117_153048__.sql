DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE,
    completion_date DATE
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT, UPDATE ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON tasks TO employee_user;
GRANT SELECT ON task_assignments TO employee_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, 80000);

INSERT INTO projects (title, description, department_id) VALUES ('Alpha', 'Migration project', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Beta', 'UI Refresh', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Gamma', 'Recruitment Drive', 2);
INSERT INTO projects (title, description, department_id) VALUES ('Delta', 'Brand Awareness', 3);
INSERT INTO projects (title, description, department_id) VALUES ('Epsilon', 'Annual Audit', 4);

INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (1, 'Schema Design', 1, 'In Progress', 40);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (1, 'Data Loading', 2, 'Pending', 80);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'CSS Updates', 3, 'Open', 20);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Job Postings', 1, 'In Progress', 10);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (4, 'Social Media', 2, 'Pending', 30);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (5, 'Year End Reports', 1, 'Open', 100);

INSERT INTO task_assignments (task_id, employee_id, assigned_date) VALUES (1, 1, '2023-10-01');
INSERT INTO task_assignments (task_id, employee_id, assigned_date) VALUES (2, 2, '2023-10-02');
INSERT INTO task_assignments (task_id, employee_id, assigned_date) VALUES (3, 2, '2023-10-05');
INSERT INTO task_assignments (task_id, employee_id, assigned_date) VALUES (4, 3, '2023-10-10');
INSERT INTO task_assignments (task_id, employee_id, assigned_date) VALUES (5, 4, '2023-10-12');
INSERT INTO task_assignments (task_id, employee_id, assigned_date) VALUES (6, 5, '2023-10-15');

INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (1, 'Project Alpha initialized.', 1);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (2, 'Project Beta design phase.', 2);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (3, 'Project Gamma starting recruitment.', 3);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (4, 'Project Delta social media push.', 4);
INSERT INTO project_logs (project_id, log_entry, author_id) VALUES (5, 'Project Epsilon financial review.', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(10) DEFAULT 'INFO';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocation SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE task_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;

COMMIT;