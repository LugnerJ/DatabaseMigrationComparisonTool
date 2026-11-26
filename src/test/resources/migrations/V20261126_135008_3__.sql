DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT DEFAULT 1,
    performance_rating NUMERIC(3, 2) DEFAULT 0.00
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY REFERENCES employees(id),
    biography TEXT,
    preferred_language VARCHAR(10),
    login_count INT DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(id),
    milestone_id INT REFERENCES project_milestones(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(id),
    author_id INT NOT NULL REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT NOT NULL REFERENCES projects(id),
    employee_id INT NOT NULL REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO employees (first_name, last_name, email, department_id, performance_rating) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, 4.50);
INSERT INTO employees (first_name, last_name, email, department_id, performance_rating) 
VALUES ('Bob', 'Jones', 'bob@company.com', 1, 3.80);

INSERT INTO projects (name, budget, start_date, manager_id) 
VALUES ('Database Migration', 50000.00, '2023-01-01', 1);

INSERT INTO tasks (project_id, title, description, priority) 
VALUES (1, 'Setup Tables', 'Define schema architecture', 5);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 2, 'Starting the migration process now.');

INSERT INTO project_assignments (project_id, employee_id, role) 
VALUES (1, 1, 'Lead Architect');

INSERT INTO project_assignments (project_id, employee_id, role) 
VALUES (1, 2, 'Senior Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN weight INT DEFAULT 1;

UPDATE employees SET performance_rating = 4.99 WHERE id = 1;
UPDATE projects SET budget = 75000.00 WHERE id = 1;
UPDATE tasks SET priority = 10 WHERE id = 1;

-- Final cleanup to verify indices
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);