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
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    priority INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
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

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'Building A', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'Building B', 'MKT01');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2023-02-20', 92000, 'Active');

INSERT INTO projects (title, description, start_date, end_date, department_id, priority) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-06-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, department_id, priority) VALUES ('Brand Refresh', 'New logo and assets', '2023-07-01', '2023-09-01', 2, 2);

INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score) VALUES (1, 'Audit legacy db', 1, '2023-06-15', 5);
INSERT INTO tasks (project_id, title, assigned_to, due_date, complexity_score) VALUES (1, 'Set up AWS accounts', 2, '2023-06-20', 8);

INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (1, 2, 'Initial audit complete', 1);
INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (2, 1, 'Waiting for security approval', 2);

INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (1, 1, 'Senior Engineer', 100);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocation_percentage) VALUES (2, 1, 'Cloud Architect', 50);

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN due_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;

-- Verification of table structure indices
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_task_assign ON tasks(assigned_to);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);

-- Cleanup of temporary columns or records could happen here, but left for visibility
-- End of migration script.