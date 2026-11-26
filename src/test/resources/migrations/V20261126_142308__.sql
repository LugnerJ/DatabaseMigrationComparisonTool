DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', '2021-03-10', 60000, 2, 'HR Specialist');
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 'In Progress', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Schema Design', 'Create core tables', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Data Import', 'Load legacy data', 2, '2023-03-01');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Manager');
GRANT SELECT ON departments TO application_user;
GRANT SELECT ON employees TO application_user;
GRANT SELECT ON projects TO application_user;
GRANT SELECT ON project_tasks TO application_user;
GRANT SELECT ON task_comments TO application_user;
GRANT SELECT ON project_assignments TO application_user;
GRANT INSERT, UPDATE ON projects TO application_user;
GRANT INSERT, UPDATE ON project_tasks TO application_user;
GRANT INSERT, UPDATE ON task_comments TO application_user;
GRANT INSERT, UPDATE ON project_assignments TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (name, location, budget, manager_name, floor_number, is_remote) VALUES ('Sales', 'Building D', 300000.00, 'Alice White', 1, FALSE);
INSERT INTO departments (name, location, budget, manager_name, floor_number, is_remote) VALUES ('Support', 'Building D', 150000.00, 'Charlie Green', 2, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, middle_name, phone_number, address) VALUES ('Alice', 'White', 'alice.white@corp.com', '2018-06-12', 110000, 3, 'Sales Manager', 'Marie', '555-0101', '123 Maple St');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, middle_name, phone_number, address) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', '2022-09-01', 75000, 4, 'Support Lead', 'James', '555-0102', '456 Oak St');
INSERT INTO projects (project_name, start_date, end_date, status, manager_id, description, priority_level, client_name) VALUES ('Upgrade Beta', '2024-01-01', '2024-06-30', 'Planned', 1, 'Refactor legacy code', 3, 'Internal');
INSERT INTO projects (project_name, start_date, end_date, status, manager_id, description, priority_level, client_name) VALUES ('Client Portal', '2024-02-15', '2024-08-15', 'Planned', 2, 'Build frontend portal', 1, 'GlobalCorp');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (2, 'Design Docs', 'Draft specifications', 1, '2024-02-20');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (3, 'UI Mockups', 'Create Figma files', 2, '2024-03-01');
INSERT INTO task_comments (task_id, comment_text, created_by_employee_id, is_edited, visibility_level) VALUES (3, 'Initial feedback looks good', 1, FALSE, 'PUBLIC');
INSERT INTO task_comments (task_id, comment_text, created_by_employee_id, is_edited, visibility_level) VALUES (4, 'Needs more contrast', 2, FALSE, 'PRIVATE');
INSERT INTO project_assignments (project_id, employee_id, role, hourly_rate, hours_allocated, notes) VALUES (2, 3, 'HR Support', 50.00, 40, 'Part-time allocation');
INSERT INTO project_assignments (project_id, employee_id, role, hourly_rate, hours_allocated, notes) VALUES (3, 4, 'Sales Contact', 75.00, 100, 'Main point of contact');
ALTER TABLE departments RENAME COLUMN manager_name TO lead_name;
ALTER TABLE departments RENAME COLUMN is_remote TO remote_status;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;
ALTER TABLE projects RENAME COLUMN client_name TO external_client;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE task_comments RENAME COLUMN visibility_level TO scope;
ALTER TABLE project_assignments RENAME COLUMN hourly_rate TO rate;
ALTER TABLE project_assignments RENAME COLUMN hours_allocated TO total_hours;
ALTER TABLE project_assignments RENAME COLUMN notes TO remarks;