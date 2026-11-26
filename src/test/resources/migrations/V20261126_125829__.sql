DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS manager_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    hours_estimated INTEGER,
    category VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);

INSERT INTO projects (title, description, manager_id, priority) VALUES ('Cloud Migration', 'Migrate servers to cloud', 1, 1);
INSERT INTO projects (title, description, manager_id, priority) VALUES ('Brand Refresh', 'New logo and assets', 2, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, hours_estimated, category) VALUES (1, 'Database backup', 1, 5, 'Infrastructure');
INSERT INTO project_tasks (project_id, task_name, assigned_to, hours_estimated, category) VALUES (1, 'Network config', 2, 10, 'Infrastructure');
INSERT INTO project_tasks (project_id, task_name, assigned_to, hours_estimated, category) VALUES (2, 'Design mockups', 2, 20, 'Creative');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN complexity_level VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;

ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);

INSERT INTO departments (name, budget, location, division) VALUES ('Human Resources', 100000.00, 'Chicago', 'Corporate');
INSERT INTO departments (name, budget, location, division) VALUES ('Sales', 300000.00, 'London', 'Commercial');
INSERT INTO departments (name, budget, location, division) VALUES ('Operations', 400000.00, 'Berlin', 'Industrial');
INSERT INTO departments (name, budget, location, division) VALUES ('Legal', 150000.00, 'Geneva', 'Compliance');
INSERT INTO departments (name, budget, location, division) VALUES ('Research', 600000.00, 'Tokyo', 'Development');

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'White', 'bob@example.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Black', 'charlie@example.com', 90000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Green', 'david@example.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Yellow', 'eve@example.com', 80000);

INSERT INTO projects (title, description, priority) VALUES ('System Audit', 'Internal review', 3);
INSERT INTO projects (title, description, priority) VALUES ('Global Expansion', 'New markets', 1);
INSERT INTO projects (title, description, priority) VALUES ('Security Patching', 'Update all endpoints', 1);
INSERT INTO projects (title, description, priority) VALUES ('Data Cleaning', 'Remove duplicates', 4);
INSERT INTO projects (title, description, priority) VALUES ('UI Improvement', 'Mobile responsiveness', 2);

INSERT INTO project_tasks (project_id, task_name, category) VALUES (3, 'Log analysis', 'Security');
INSERT INTO project_tasks (project_id, task_name, category) VALUES (3, 'Patch deployment', 'Security');
INSERT INTO project_tasks (project_id, task_name, category) VALUES (4, 'SQL Scripting', 'Data');
INSERT INTO project_tasks (project_id, task_name, category) VALUES (5, 'CSS Refactoring', 'Frontend');
INSERT INTO project_tasks (project_id, task_name, category) VALUES (5, 'Image optimization', 'Frontend')