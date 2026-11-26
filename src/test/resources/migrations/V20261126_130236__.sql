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
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    body TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;

INSERT INTO departments (id, name, code, office_location, budget) VALUES (1, 'Engineering', 'ENG', 'Building A', 5000000.00);
INSERT INTO departments (id, name, code, office_location, budget) VALUES (2, 'Marketing', 'MKT', 'Building B', 2000000.00);
INSERT INTO departments (id, name, code, office_location, budget) VALUES (3, 'Sales', 'SLS', 'Building C', 1500000.00);
INSERT INTO departments (id, name, code, office_location, budget) VALUES (4, 'HR', 'HRD', 'Building A', 500000.00);
INSERT INTO departments (id, name, code, office_location, budget) VALUES (5, 'Finance', 'FIN', 'Building C', 1200000.00);

INSERT INTO employees (id, department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000);
INSERT INTO employees (id, department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 75000);
INSERT INTO employees (id, department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 2, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 65000);
INSERT INTO employees (id, department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 3, 'Diana', 'Prince', 'diana@company.com', '2023-01-20', 85000);
INSERT INTO employees (id, department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 4, 'Edward', 'Norton', 'edward@company.com', '2023-02-10', 70000);
INSERT INTO employees (id, department_id, first_name, last_name, email, hire_date, salary) VALUES (6, 5, 'Fiona', 'Gallagher', 'fiona@company.com', '2023-05-15', 90000);

INSERT INTO projects (id, owner_id, title, description, status, priority) VALUES (1, 1, 'System Migration', 'Migrate legacy data', 'in-progress', 5);
INSERT INTO projects (id, owner_id, title, description, status, priority) VALUES (2, 1, 'UI Refresh', 'Update dashboard', 'planned', 2);
INSERT INTO projects (id, owner_id, title, description, status, priority) VALUES (3, 1, 'Annual Audit', 'Financial audit 2024', 'planned', 3);
INSERT INTO projects (id, owner_id, title, description, status, priority) VALUES (4, 1, 'Q4 Campaign', 'Marketing launch', 'in-progress', 4);
INSERT INTO projects (id, owner_id, title, description, status, priority) VALUES (5, 2, 'Hiring Drive', 'Recruit talent', 'in-progress', 2);

INSERT INTO project_tasks (id, project_id, assigned_to, title, body, deadline) VALUES (1, 1, 2, 'Setup', 'Install nodes', '2024-12-01 09:00:00');
INSERT INTO project_tasks (id, project_id, assigned_to, title, body, deadline) VALUES (2, 1, 2, 'Config', 'Setup standby', '2024-12-05 17:00:00');
INSERT INTO project_tasks (id, project_id, assigned_to, title, body, deadline) VALUES (3, 3, 6, 'Ledger', 'Extract records', '2024-11-20 12:00:00');
INSERT INTO project_tasks (id, project_id, assigned_to, title, body, deadline) VALUES (4, 4, 3, 'Ads', 'Buy social ads', '2024-12-15 15:00:00');
INSERT INTO project_tasks (id, project_id, assigned_to, title, body, deadline) VALUES (5, 5, 5, 'Job Desc', 'Update portal', '2024-11-25 10:00:00');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Review security');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Done by Friday');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Dev');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 4, 'Marketing Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (6, 3, 'Analyst');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (5, 5, 'Recruiter');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

SELECT setval('departments_id_seq', (SELECT MAX(id) FROM departments));
SELECT setval('employees_id_seq', (SELECT MAX(id) FROM employees));
SELECT setval('projects_id_seq', (SELECT MAX(id) FROM projects));
SELECT setval('project_tasks_id_seq', (SELECT MAX(id) FROM project_tasks));
SELECT setval('task_comments_id_seq', (SELECT MAX(id) FROM task_comments));
SELECT setval('project_assignments_id_seq', (SELECT MAX(id) FROM project_assignments))