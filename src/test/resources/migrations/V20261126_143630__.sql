DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INT,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    commented_by INT REFERENCES employees(id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_alpha;

GRANT SELECT ON departments TO dev_user_beta;
GRANT SELECT ON employees TO dev_user_beta;
GRANT SELECT ON projects TO dev_user_beta;
GRANT SELECT ON tasks TO dev_user_beta;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building E', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 88000, '2020-02-20');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2021-03-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 82000, '2019-05-05');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 68000, '2022-07-22');

INSERT INTO projects (name, manager_id, status, start_date) VALUES ('Apollo', 1, 'Active', '2023-01-01');
INSERT INTO projects (name, manager_id, status, start_date) VALUES ('Zeus', 2, 'Planning', '2023-06-01');
INSERT INTO projects (name, manager_id, status, start_date) VALUES ('Hermes', 3, 'Completed', '2022-01-01');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Setup DB', 'Initialize main schema', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Configure CI', 'Setup GitHub Actions', 2, '2023-02-15');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Market Research', 'Analyze competitors', 1, '2023-07-01');

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Database schema finalized', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Need more disk space', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Waiting for credentials', 1);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Strategist');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'HQ';
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN seniority_years INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN full_name TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN last_reviewed_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN department_history TEXT;