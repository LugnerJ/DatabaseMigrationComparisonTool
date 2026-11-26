DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT, INSERT ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2023-02-20', 1);
INSERT INTO projects (project_name, priority, description) VALUES ('Database Migration', 1, 'Migration to Postgres 16');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Setup Schema', 1, 'In Progress');
INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_history ADD COLUMN summary VARCHAR(500);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_dept INTEGER REFERENCES departments(dept_id);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE task_history ADD COLUMN execution_time INTERVAL;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50) DEFAULT 'public';
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);