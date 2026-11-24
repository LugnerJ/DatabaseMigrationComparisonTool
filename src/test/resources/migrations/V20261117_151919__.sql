DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob@example.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Black', 'charlie@example.com', 4, 75000);

INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', 'Active');
INSERT INTO projects (title, description, start_date, status) VALUES ('New Website', 'Launch new marketing site', '2023-02-01', 'Planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('Security Audit', 'System security assessment', '2023-03-01', 'In Progress');
INSERT INTO projects (title, description, start_date, status) VALUES ('HR Portal', 'Build internal HR site', '2023-04-01', 'Planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('Sales CRM', 'Upgrade sales tracker', '2023-05-01', 'Completed');

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Analyze Infrastructure', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup AWS', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 4, 'Design Mockups', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 1, 'Penetration Test', 60);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (5, 5, 'Data Migration', 100);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting analysis');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Pending access credentials');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'AWS infrastructure ready');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Security report generated');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Migrated all client records');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_id INTEGER;

COMMENT ON TABLE employees IS 'Table for storing staff information';
COMMENT ON TABLE projects IS 'Table for tracking current projects';
COMMENT ON COLUMN employees.salary IS 'Annual base salary';
COMMENT ON COLUMN projects.budget_estimate IS 'Estimated cost for the project';