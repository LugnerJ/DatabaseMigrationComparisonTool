DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(50),
    emergency_contact VARCHAR(255),
    social_security_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT,
    owner_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(20),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    milestone_name VARCHAR(100),
    notes TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    flagged_for_review BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_lead;
GRANT SELECT, INSERT ON task_comments TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'CTO');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 'HR Lead');
INSERT INTO projects (project_name, budget_allocated, status, owner_id) VALUES ('Migration Project', 250000, 'In Progress', 1);
INSERT INTO tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (1, 'Refactor DB', 1, 'High', 8);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the migration phase now.');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'HR Compliance Monitor', 20);
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, 'Developer');
INSERT INTO tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (1, 'Update Migrations', 3, 'Medium', 5);
INSERT INTO projects (project_name, budget_allocated, status, owner_id) VALUES ('Cloud Infra', 500000, 'Planned', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 3, 'Cloud Engineer', 100);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'This looks good to go.');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 1, 'QA Lead');
INSERT INTO tasks (project_id, title, assigned_to, priority, complexity_score) VALUES (2, 'Setup Terraform', 3, 'High', 7);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 4, 'QA Auditor', 50);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Will begin testing next week.');