DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours NUMERIC(5, 2),
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Marketing', 'Building E', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-20', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 4, '2022-01-05', 90000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (5, 'Evan', 'Wright', 'evan@company.com', 3, '2023-02-12', 65000.00);

INSERT INTO projects (project_id, title, description, start_date, status, priority) VALUES (1, 'Cloud Migration', 'Migrate legacy servers to AWS', '2024-01-01', 'active', 5);
INSERT INTO projects (project_id, title, description, start_date, status, priority) VALUES (2, 'Design Overhaul', 'Update UI components', '2024-02-01', 'in-progress', 3);
INSERT INTO projects (project_id, title, description, start_date, status, priority) VALUES (3, 'HR Portal', 'New employee benefits site', '2024-03-01', 'planned', 2);
INSERT INTO projects (project_id, title, description, start_date, status, priority) VALUES (4, 'Sales Dashboard', 'Real-time analytics tool', '2024-04-01', 'planned', 4);
INSERT INTO projects (project_id, title, description, start_date, status, priority) VALUES (5, 'Social Media Campaign', 'Q2 marketing outreach', '2024-05-01', 'planned', 1);

INSERT INTO tasks (task_id, project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 1, 1, 'Analyze Infrastructure', '2024-01-15', 40.00);
INSERT INTO tasks (task_id, project_id, assigned_to, title, due_date, estimated_hours) VALUES (2, 1, 2, 'Setup Terraform', '2024-01-20', 30.00);
INSERT INTO tasks (task_id, project_id, assigned_to, title, due_date, estimated_hours) VALUES (3, 2, 3, 'Create Style Guide', '2024-02-15', 20.00);
INSERT INTO tasks (task_id, project_id, assigned_to, title, due_date, estimated_hours) VALUES (4, 4, 4, 'Define Data Sources', '2024-04-10', 15.00);
INSERT INTO tasks (task_id, project_id, assigned_to, title, due_date, estimated_hours) VALUES (5, 3, 5, 'Review Benefits Docs', '2024-03-10', 10.00);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (1, 1, 1, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (2, 2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (3, 3, 2, 'Lead Designer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (4, 4, 4, 'Project Manager');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (5, 5, 3, 'HR Coordinator');

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 1, 'Initial analysis completed.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1, 2, 'Terraform scripts ready for review.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 3, 3, 'Style guide v1 is up.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (4, 4, 4, 'Waiting for DB access.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5, 5, 5, 'Need more documentation from HR.');

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;