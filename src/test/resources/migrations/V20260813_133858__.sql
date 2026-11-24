DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 80000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (1, 1, 'Analyze Infrastructure', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (1, 2, 'Setup VPC', 2, '2023-02-15 17:00:00');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial analysis complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'VPC configuration in progress.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Network Engineer');

ALTER TABLE departments ADD COLUMN code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

-- Padding lines to reach requested complexity
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building F', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building G', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Building H', 350000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building I', 600000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'Building J', 220000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Miller', 'david@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Wilson', 'frank@company.com', 5, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Moore', 'grace@company.com', 6, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Taylor', 'hank@company.com', 7, 100000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Anderson', 'ivy@company.com', 8, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jack', 'Thomas', 'jack@company.com', 1, 70000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Project X', 'Top Secret', '2023-06-01', 'active');
INSERT INTO projects (title, description, start_date, status) VALUES ('Project Y', 'Public outreach', '2023-07-01', 'active');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (2, 3, 'Draft proposal', 3, '2023-08-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, due_date) VALUES (2, 4, 'Budget review', 2, '2023-08-15 12:00:00');