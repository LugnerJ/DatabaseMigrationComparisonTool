DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_grade INTEGER;
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, role_type) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_type) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_type) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_type) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 80000, 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_type) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 90000, 'Analyst');

INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (1, 'Database Migration', 'In Progress', 50000);
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (1, 'Cloud Transition', 'Planning', 120000);
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (2, 'API Refactoring', 'Completed', 30000);
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (4, 'HR Audit', 'In Progress', 15000);
INSERT INTO projects (owner_id, title, status, budget_allocated) VALUES (5, 'Q3 Sales Report', 'On Hold', 5000);

INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Setup Schemas', 10.5);
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Migrate Data', 40.0);
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 2, 'Research Providers', 20.0);
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (3, 2, 'Update Endpoints', 15.0);
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (4, 4, 'Gather Records', 5.0);

INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (2, 2, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (3, 2, 'Implementer');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (4, 4, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (5, 5, 'Coordinator');

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Ensure indices are included.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 1, 'Check for data types consistency.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 2, 'Waiting for vendor docs.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 2, 'Tested and passed.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (5, 4, 'Need more samples.');