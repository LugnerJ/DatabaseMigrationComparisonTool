DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_name VARCHAR(255),
    file_size_bytes BIGINT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT, UPDATE ON tasks TO intern_user;
GRANT SELECT, INSERT ON task_comments TO intern_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-06-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2018-08-30');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Q3 Campaign', 'Global branding strategy', '2023-07-01', 2, 'planned');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('HR Portal', 'Employee self-service tool', '2023-04-15', 4, 'in-progress');

INSERT INTO tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'Inventory Assets', 1, '2023-02-01', 1);
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'Draft Architecture', 2, '2023-02-15', 3);
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to) VALUES (2, 'Design Banners', 1, '2023-08-01', 2);
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to) VALUES (3, 'Define Requirements', 2, '2023-05-01', 4);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial assessment completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Inventory export looks good.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Need more details on architecture.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Design approved by management.');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 1, 'Infrastructure Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'Marketing Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (4, 3, 'Product Owner');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate DECIMAL(15,2);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN uploaded_by INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;