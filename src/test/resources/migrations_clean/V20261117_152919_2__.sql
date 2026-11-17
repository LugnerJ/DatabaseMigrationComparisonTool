DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    status VARCHAR(20),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    comment_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO developer_role;
GRANT developer_role TO junior_dev;
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 80000, '2021-03-10');
INSERT INTO projects (project_name, status, start_date, end_date, manager_id) VALUES ('Migration Alpha', 'Active', '2023-01-01', '2023-12-31', 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize schema and roles', 1, 2);
INSERT INTO task_comments (task_id, author_id, content, comment_date) VALUES (1, 1, 'Looks good', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (2, 1, 'Lead Developer');
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);