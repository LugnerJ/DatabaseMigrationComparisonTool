DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assignment_date DATE
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;
GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Floor 2', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2023-01-15', 85000, 'ACTIVE');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2023-02-20', 92000, 'ACTIVE');
INSERT INTO projects (project_name, description, start_date, end_date, priority_level) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-12-31', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status) VALUES (1, 'Infrastructure Setup', 40, 'IN_PROGRESS');
INSERT INTO task_comments (task_id, comment_body, created_at) VALUES (1, 'Initial setup complete', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_date) VALUES (1, 1, 'Lead Architect', '2024-01-02');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Bob', 'Johnson', 'bob.johnson@company.com', '2023-03-10', 60000, 'ACTIVE');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Alice', 'Brown', 'alice.brown@company.com', '2023-04-05', 65000, 'ACTIVE');
INSERT INTO projects (project_name, description, start_date, end_date, priority_level) VALUES ('Social Media Campaign', 'Q2 Marketing blitz', '2024-04-01', '2024-06-30', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status) VALUES (2, 'Design Banners', 20, 'PENDING');
INSERT INTO task_comments (task_id, comment_body, created_at) VALUES (2, 'Need assets from design team', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_date) VALUES (3, 2, 'Content Manager', '2024-04-02');
INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_date) VALUES (4, 2, 'Strategist', '2024-04-02');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Charlie', 'Davis', 'charlie.davis@company.com', '2023-05-12', 78000, 'ACTIVE');
INSERT INTO projects (project_name, description, start_date, end_date, priority_level) VALUES ('Security Audit', 'Annual security check', '2024-07-01', '2024-08-31', 1);
INSERT INTO project_tasks (project_id, task_title, estimated_hours, status) VALUES (3, 'Penetration Testing', 60, 'PLANNED');
INSERT INTO task_comments (task_id, comment_body, created_at) VALUES (3, 'Starting soon', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (emp_id, project_id, role_name, assignment_date) VALUES (5, 3, 'Security Lead', '2024-07-01');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;
UPDATE departments SET contact_person = 'Manager A' WHERE dept_id = 1;
UPDATE departments SET contact_person = 'Manager B' WHERE dept_id = 2;
UPDATE projects SET is_active = TRUE WHERE project_id = 1;
UPDATE projects SET is_active = TRUE WHERE project_id = 2;
UPDATE projects SET is_active = TRUE WHERE project_id = 3;