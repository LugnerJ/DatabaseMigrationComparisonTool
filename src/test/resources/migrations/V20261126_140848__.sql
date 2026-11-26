DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    category_id INTEGER REFERENCES project_categories(category_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assignment_start DATE
);

CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO migration_user;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_categories TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john@company.com', 1, '2022-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane@company.com', 1, '2022-02-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice@company.com', 2, '2021-06-10', 70000);

INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 50000);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated) VALUES ('Web Redesign', '2023-03-01', '2023-09-01', 'Planning', 2, 30000);

INSERT INTO project_categories (category_name, description) VALUES ('Infrastructure', 'Back-end and systems');
INSERT INTO project_categories (category_name, description) VALUES ('Frontend', 'UI/UX development');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, complexity_score, category_id) VALUES (1, 'Schema Design', 1, '2023-05-01', 5, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, complexity_score, category_id) VALUES (1, 'Data Import', 2, '2023-06-01', 8, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, complexity_score, category_id) VALUES (2, 'Wireframes', 3, '2023-04-15', 3, 2);

INSERT INTO task_comments (task_id, comment_body, author_id, created_at) VALUES (1, 'Initial phase completed.', 1, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_body, author_id, created_at) VALUES (1, 'Proceeding to indexing.', 2, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_body, author_id, created_at) VALUES (3, 'Waiting for stakeholder approval.', 3, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_start) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_start) VALUES (2, 1, 'Developer', '2023-01-01');
INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_start) VALUES (3, 2, 'Designer', '2023-03-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);