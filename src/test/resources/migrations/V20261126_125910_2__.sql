DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER,
    budget_allocation INTEGER,
    tags TEXT[]
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    completion_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_effort INTEGER,
    actual_effort INTEGER,
    priority VARCHAR(20),
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT NOT NULL,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, description, location) VALUES ('Engineering', 500000.00, 'Core technical development team', 'Building A');
INSERT INTO departments (name, budget, description, location) VALUES ('Human Resources', 150000.00, 'People operations', 'Building B');
INSERT INTO departments (name, budget, description, location) VALUES ('Marketing', 250000.00, 'Global branding and ads', 'Building C');
INSERT INTO departments (name, budget, description, location) VALUES ('Finance', 300000.00, 'Financial planning and accounting', 'Building D');
INSERT INTO departments (name, budget, description, location) VALUES ('Research', 400000.00, 'Innovation laboratory', 'Building E');

INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Bob', 'Johnson', 'bob@company.com', 85000, 1, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Charlie', 'Davis', 'charlie@company.com', 75000, 2, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Diana', 'Miller', 'diana@company.com', 90000, 3, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, salary, department_id, role) VALUES ('Edward', 'Wilson', 'edward@company.com', 80000, 5, 'Researcher');

INSERT INTO projects (project_name, start_date, department_id, priority_level, status) VALUES ('System Overhaul', '2024-01-01', 1, 1, 'in-progress');
INSERT INTO projects (project_name, start_date, department_id, priority_level, status) VALUES ('Brand Refresh', '2024-02-15', 3, 2, 'planned');
INSERT INTO projects (project_name, start_date, department_id, priority_level, status) VALUES ('Data Analytics', '2024-03-01', 5, 1, 'planned');

INSERT INTO tasks (project_id, task_title, assigned_to, status) VALUES (1, 'Database migration', 1, 'pending');
INSERT INTO tasks (project_id, task_title, assigned_to, status) VALUES (1, 'API documentation', 2, 'in-progress');
INSERT INTO tasks (project_id, task_title, assigned_to, status) VALUES (2, 'Design new logo', 4, 'pending');
INSERT INTO tasks (project_id, task_title, assigned_to, status) VALUES (3, 'Algorithm research', 5, 'in-progress');

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 4, 'Marketing Manager');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (3, 5, 'Research Analyst');

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial migration plan created', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Adding Swagger documentation', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Initial findings look promising', 5);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'open';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT true;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT false;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN is_full_time SET DEFAULT true;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN tags SET DEFAULT '{}';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 'medium';
ALTER TABLE projects ALTER COLUMN total_estimated_hours SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN estimated_effort SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN due_date SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN priority VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;