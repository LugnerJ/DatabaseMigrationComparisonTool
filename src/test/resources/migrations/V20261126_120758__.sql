DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE NOT NULL,
    end_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT, UPDATE ON tasks, task_comments TO developer_user;
GRANT SELECT ON projects, project_members, departments, employees TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Alice', 'Smith', 'alice.s@company.com', 1, '2023-01-10', 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Bob', 'Johnson', 'bob.j@company.com', 1, '2023-02-15', 'Junior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', 2, '2023-03-20', 'Manager');

INSERT INTO projects (name, start_date, budget, status) VALUES ('Cloud Migration', '2024-01-01', 50000.00, 'active');
INSERT INTO projects (name, start_date, budget, status) VALUES ('Brand Refresh', '2024-02-01', 25000.00, 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Database Migration', 'Migrate production data', 2, 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'VPC configuration started.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Waiting for security approval.');

INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, start_date) VALUES (1, 1, 100, '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage, start_date) VALUES (1, 2, 50, '2024-01-01');

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_members;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(60);
ALTER TABLE departments ALTER COLUMN code TYPE VARCHAR(15);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(60);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN content TYPE VARCHAR(2000);