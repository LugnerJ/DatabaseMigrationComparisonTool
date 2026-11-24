DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority SMALLINT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, UPDATE ON tasks TO lead_developer;
GRANT SELECT ON projects TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Sales', 300000.00), ('HR', 150000.00), ('Operations', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000), ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2019-03-22', 92000), ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2021-06-10', 70000), ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, '2022-02-01', 65000), ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, '2018-11-12', 75000);
INSERT INTO projects (title, description, start_date, budget_allocated, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 50000, 1), ('Mobile App Redesign', 'Revamp UX for iOS and Android', '2023-03-15', 30000, 2), ('HR Portal', 'New employee self-service site', '2023-05-01', 20000, 3);
INSERT INTO tasks (project_id, assigned_to, title, details, deadline, estimated_hours) VALUES (1, 1, 'Analyze Infrastructure', 'Scan all current server configs', '2023-01-20', 40), (1, 2, 'Draft Migration Plan', 'Outline steps for data transfer', '2023-01-25', 24), (2, 3, 'User Testing', 'Conduct interviews with beta users', '2023-04-01', 30), (3, 5, 'Create DB Schema', 'Design SQL structure for HR data', '2023-05-15', 50);
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect'), (2, 1, 'System Engineer'), (3, 2, 'UI Designer'), (5, 3, 'Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial analysis is 50% done.'), (1, 2, 'Let me know if you need help.'), (2, 2, 'Drafting document now.');