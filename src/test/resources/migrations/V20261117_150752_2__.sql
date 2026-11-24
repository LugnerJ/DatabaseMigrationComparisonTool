DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(200)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    client_name VARCHAR(255),
    total_estimated_hours INTEGER,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_cost INTEGER,
    task_category VARCHAR(100)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_visible_to_client BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
ALTER TABLE departments ALTER COLUMN name SET DEFAULT 'General';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_visible_to_client SET DEFAULT FALSE;
INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-10', 60000, 1, 'Junior Developer');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Migration Alpha', 'Database migration project', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score, task_category) VALUES (1, 'Schema Refactoring', 2, 5, 'Development');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Started working on the refactoring task.');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Lead Developer', 120);
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'Completed' WHERE id = 1 AND total_estimated_hours IS NULL;
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 3);
INSERT INTO projects (name, status) VALUES ('Market Expansion', 'Planned');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Initial Research');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Please review the initial findings.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Analyst');
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE projects SET priority = 2 WHERE name = 'Market Expansion';
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2023-09-01', 4);
INSERT INTO projects (name, status) VALUES ('Onboarding Portal', 'Pending');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Setup DB');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Initial commit done.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 1, 'Supervisor');
UPDATE employees SET is_active = FALSE WHERE email = 'bob@company.com';
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Reviewing the PR.');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Testing phase');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Tester');