DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO analyst_user;
GRANT ALL PRIVILEGES ON departments, employees, projects, tasks, task_comments, project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Human Resources', 100000.00, 'Chicago');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, role_title) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Lead Engineer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, role_title) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'Developer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary, role_title) VALUES (3, 2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 'Analyst');
INSERT INTO projects (project_id, name, start_date, status, priority, manager_id) VALUES (1, 'Alpha Migration', '2023-01-01', 'Active', 1, 1);
INSERT INTO projects (project_id, name, start_date, status, priority, manager_id) VALUES (2, 'Beta Launch', '2023-06-01', 'Planning', 2, 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours) VALUES (1, 1, 2, 'DB Schema Design', 'Define tables and relations', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours) VALUES (2, 1, 2, 'Query Optimization', 'Improve index usage', 20);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, estimated_hours) VALUES (3, 2, 3, 'Market Research', 'Competitor analysis', 80);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 1, 'Looks good, proceeding with implementation.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 2, 2, 'Added indexes to the foreign keys.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 1, 2, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 2, 3, 'Lead Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE employees ADD COLUMN skills TEXT[];
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(200);
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN assigned_to DROP NOT NULL;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);