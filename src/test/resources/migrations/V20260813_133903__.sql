DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours NUMERIC(10, 2)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    completion_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated NUMERIC(8, 2),
    role_description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice');
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP, 'Bob');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15', 85000.00, TRUE, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2023-02-20', 92000.00, TRUE, 'Architect');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1, 102, 1200.00);
INSERT INTO tasks VALUES (1, 1, 'Setup VPC', 'Configure network architecture', '2024-02-01 17:00:00', 101, 100);
INSERT INTO task_comments VALUES (1, 1, 'VPC setup complete', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1, 101, 160.00, 'Backend Development');
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
UPDATE employees SET seniority_level = 'Senior' WHERE emp_id = 101;
UPDATE employees SET seniority_level = 'Lead' WHERE emp_id = 102;
UPDATE projects SET version_number = '1.0.0' WHERE project_id = 1;
UPDATE tasks SET severity_score = 5 WHERE task_id = 1;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', 2, '2024-03-01', 70000.00, TRUE, 'Designer');
INSERT INTO projects VALUES (2, 'Brand Overhaul', '2024-04-01', '2024-09-01', 'Planning', 2, 103, 500.00);
INSERT INTO project_assignments VALUES (2, 2, 103, 80.00, 'UI Lead');
UPDATE projects SET status = 'Active' WHERE project_id = 2;
INSERT INTO tasks VALUES (2, 2, 'Logo Design', 'Create new vector assets', '2024-05-15 09:00:00', 103, 0);
UPDATE tasks SET severity_score = 2 WHERE task_id = 2;
INSERT INTO task_comments VALUES (2, 2, 'Initial draft shared', 103, CURRENT_TIMESTAMP);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
COMMIT;