DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority SMALLINT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('Engineering', 500000, 'ENG-01', 'Floor 1');
INSERT INTO departments (name, budget, internal_code, office_location) VALUES ('Marketing', 250000, 'MKT-01', 'Floor 2');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, phone_number) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, TRUE, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, active, phone_number) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 82000, TRUE, '555-0102');

INSERT INTO projects (title, start_date, deadline, manager_id, priority, progress_percentage) VALUES ('Migration Project', '2023-01-01', '2024-01-01', 1, 1, 50);

INSERT INTO tasks (project_id, description, status, due_date, estimated_hours, is_completed, severity_level) VALUES (1, 'Setup DB', 'In Progress', '2023-12-01', 40, FALSE, 'High');

INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (1, 'Initial migration scripts ready', 2, FALSE);

INSERT INTO project_assignments (employee_id, project_id, role_description, workload_percent, is_lead) VALUES (1, 1, 'Lead Architect', 100, TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description, workload_percent, is_lead) VALUES (2, 1, 'Database Engineer', 80, FALSE);

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_dept_code ON departments(internal_code);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_projects_deadline ON projects(deadline);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_emp_lastname ON employees(last_name);
CREATE INDEX idx_tasks_severity ON tasks(severity_level);
CREATE INDEX idx_project_assignments_role ON project_assignments(role_description);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_employees_active ON employees(active);
CREATE INDEX idx_projects_title ON projects(title);
CREATE INDEX idx_task_comments_timestamp ON task_comments(posted_at);
CREATE INDEX idx_project_assignments_assigned_at ON project_assignments(assigned_at)