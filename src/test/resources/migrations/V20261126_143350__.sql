DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'London');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Backend Dev');
INSERT INTO projects (title, description, start_date, status, priority) VALUES ('Migration Alpha', 'Database overhaul', '2023-01-01', 'Active', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Schema Design', 'Create tables', 1, '2023-02-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Design approved by lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO departments (name, budget, location) VALUES ('HR', 1000000, 'Berlin');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-10', 70000, 'HR Manager');
INSERT INTO projects (title, description, start_date, status, priority) VALUES ('Office Renovation', 'Paint walls', '2023-06-01', 'Planned', 3);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Pick Colors', 'Choose paint', 3, '2023-06-15');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Selected blue color');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Supervisor');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000, 'Tokyo');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'David', 'Lee', 'david@company.com', '2022-02-20', 80000, 'Sales Rep');
INSERT INTO projects (title, description, start_date, status, priority) VALUES ('Global Expansion', 'New market entry', '2023-09-01', 'Planned', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (3, 'Market Research', 'Analyze data', 4, '2023-10-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Market trends report ready');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Market Analyst');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;