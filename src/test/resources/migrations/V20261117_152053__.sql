DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2023-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, '2023-02-20');
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('Core Migration', '2023-03-01', 'in-progress', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 2, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial setup complete');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE employees ALTER COLUMN office_location SET DEFAULT 'HQ-North';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Builder', 'bob@example.com', 1, '2023-05-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Wonder', 'alice@example.com', 2, '2023-06-01');
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('Cloud Deployment', '2023-07-01', 'active', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Config AWS', 1, 80);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Checking firewall rules');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 1, 'Project Lead');
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'cbrown@example.com', 3, '2023-08-01');
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('Internal Portal', '2023-09-01', 'planned', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'UI Design', 2, 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Drafting wireframes');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 2, 'UI Designer');
INSERT INTO departments (name, code, budget) VALUES ('Legal', 'LEG', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Diana', 'Prince', 'diana@example.com', 4, '2023-10-01');
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('Privacy Compliance', '2023-11-01', 'planned', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (4, 'Review Policies', 1, 50);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Awaiting signatures');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 1, 'Legal Lead');
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND', 750000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Edward', 'Norton', 'enorton@example.com', 5, '2023-12-01');
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('AI Initiative', '2024-01-01', 'planned', 2);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (5, 'Data Cleansing', 2, 100);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 2, 'Data ingestion started');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 2, 'Data Scientist');