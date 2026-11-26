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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_text TEXT;
GRANT SELECT ON departments TO application_user;
GRANT SELECT ON employees TO application_user;
GRANT SELECT ON projects TO application_user;
GRANT SELECT ON project_tasks TO application_user;
GRANT SELECT ON task_comments TO application_user;
GRANT SELECT ON project_assignments TO application_user;
GRANT INSERT ON departments TO application_user;
GRANT INSERT ON employees TO application_user;
GRANT INSERT ON projects TO application_user;
GRANT INSERT ON project_tasks TO application_user;
GRANT INSERT ON task_comments TO application_user;
GRANT INSERT ON project_assignments TO application_user;
GRANT UPDATE ON departments TO application_user;
GRANT UPDATE ON employees TO application_user;
GRANT UPDATE ON projects TO application_user;
GRANT UPDATE ON project_tasks TO application_user;
GRANT UPDATE ON task_comments TO application_user;
GRANT UPDATE ON project_assignments TO application_user;
INSERT INTO departments (name, location, budget, internal_code, manager_email, floor_number) VALUES ('IT', 'Building A', 500000, 'DEPT_IT', 'manager@company.com', 1);
INSERT INTO departments (name, location, budget, internal_code, manager_email, floor_number) VALUES ('HR', 'Building B', 200000, 'DEPT_HR', 'hr@company.com', 2);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, phone_number, date_of_birth, office_building) VALUES (1, 'John', 'Doe', 'john@company.com', 80000, '2020-01-10', '555-0101', '1990-05-15', 'A');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, phone_number, date_of_birth, office_building) VALUES (2, 'Jane', 'Smith', 'jane@company.com', 75000, '2021-03-22', '555-0102', '1992-08-20', 'B');
INSERT INTO projects (title, description, start_date, end_date, status, client_name, contract_value, security_clearance_level) VALUES ('Alpha', 'Migration project', '2023-01-01', '2023-12-31', 'active', 'Client X', 100000, 1);
INSERT INTO projects (title, description, start_date, end_date, status, client_name, contract_value, security_clearance_level) VALUES ('Beta', 'Security audit', '2023-06-01', '2024-06-01', 'planned', 'Client Y', 250000, 2);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, deadline, sub_task_count, is_completed, completion_notes) VALUES (1, 'Setup DB', 1, 20, '2023-02-01', 5, FALSE, 'In progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, deadline, sub_task_count, is_completed, completion_notes) VALUES (2, 'Review logs', 2, 10, '2023-07-01', 2, FALSE, 'Pending');
INSERT INTO task_comments (task_id, comment_text, author_id, edit_count, is_pinned, reaction_count) VALUES (1, 'Looks good', 1, 0, TRUE, 5);
INSERT INTO task_comments (task_id, comment_text, author_id, edit_count, is_pinned, reaction_count) VALUES (2, 'Need more info', 2, 1, FALSE, 0);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated, performance_rating, feedback_text) VALUES (1, 1, 'Lead Developer', 100, 5, 'Excellent');
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated, performance_rating, feedback_text) VALUES (2, 2, 'Project Manager', 80, 4, 'Good');