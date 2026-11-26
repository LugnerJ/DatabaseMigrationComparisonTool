DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    office_location VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    client_reference_id VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    priority VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (name, budget_code, manager_name, office_location) VALUES ('Engineering', 'ENG-001', 'Alice Smith', 'Building A');
INSERT INTO departments (name, budget_code, manager_name, office_location) VALUES ('Marketing', 'MKT-001', 'Bob Jones', 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 82000.00, 'Senior Developer');
INSERT INTO projects (title, start_date, end_date, priority_level, status, department_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, estimated_hours, description) VALUES (1, 1, 'Setup DB', '2023-02-01', 40, 'Database infrastructure setup');
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, estimated_hours, description) VALUES (1, 2, 'API Design', '2023-03-01', 60, 'Design REST API');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Completed initial setup');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Verified migrations');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Contributor');
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, budget_code, manager_name, office_location, internal_notes) VALUES ('HR', 'HR-99', 'Sarah Connor', 'Building C', 'Human Resources Department');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number) VALUES (3, 'Kyle', 'Reese', 'kyle@example.com', '2022-05-10', 60000.00, 'Recruiter', '555-0101');
INSERT INTO projects (title, start_date, end_date, priority_level, status, department_id, budget_estimate) VALUES ('Employee Portal', '2023-06-01', '2024-01-01', 2, 'Planned', 3, 50000.00);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, estimated_hours, description, difficulty_score) VALUES (2, 3, 'Requirement Gathering', '2023-07-01', 20, 'Define scope', 3);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (3, 3, 'Starting task', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_manager) VALUES (2, 3, 'Lead Recruiter', TRUE);
INSERT INTO departments (name, budget_code, manager_name, office_location, internal_notes) VALUES ('Sales', 'SLS-001', 'John Wick', 'Building D', 'Sales Department');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number) VALUES (4, 'Winston', 'Scott', 'winston@example.com', '2019-11-11', 95000.00, 'Sales Director', '555-0202');
INSERT INTO projects (title, start_date, end_date, priority_level, status, department_id, budget_estimate) VALUES ('Q4 Sales Drive', '2023-10-01', '2023-12-31', 1, 'Active', 4, 150000.00);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, estimated_hours, description, difficulty_score) VALUES (3, 4, 'Targeting Leads', '2023-10-15', 100, 'Identify top 50 clients', 5);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (4, 4, 'Ready to launch', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_manager) VALUES (3, 4, 'Manager', TRUE);
INSERT INTO departments (name, budget_code, manager_name, office_location, internal_notes) VALUES ('Legal', 'LEG-001', 'Matt Murdock', 'Building E', 'Legal Counsel');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number) VALUES (5, 'Foggy', 'Nelson', 'foggy@example.com', '2020-02-20', 88000.00, 'Counselor', '555-0303');
INSERT INTO projects (title, start_date, end_date, priority_level, status, department_id, budget_estimate) VALUES ('Contract Review', '2023-01-01', '2023-12-31', 3, 'Active', 5, 20000.00);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, estimated_hours, description, difficulty_score) VALUES (4, 5, 'Client Contracts', '2023-11-01', 200, 'Review pending contracts', 8);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (5, 5, 'Still working on the fine print', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_manager) VALUES (4, 5, 'Legal Lead', TRUE)