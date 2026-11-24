DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON project_tasks TO junior_dev;
GRANT SELECT, UPDATE(completed, actual_hours) ON project_tasks TO junior_dev;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 1000000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'CTO');
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Dev');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Migration Alpha', '2023-01-01', 1, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (1, 'Setup DB', 2, '2023-02-01');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (1, 'Refactor', 2, '2023-03-01');
UPDATE employees SET salary = 120000 WHERE id = 1;
UPDATE employees SET salary = 85000 WHERE id = 2;
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_employees_email ON employees(email);
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'Lead Marketer');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Global Expansion', '2023-06-01', 3, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (2, 'Market Analysis', 3, '2023-07-01');
UPDATE projects SET budget_estimate = 500000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 750000.00 WHERE id = 2;
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (1, 'Audit', 1, '2023-08-01');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (2, 'Campaign Launch', 3, '2023-09-01');
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET remote_work_status = TRUE WHERE id = 2;
UPDATE employees SET remote_work_status = FALSE WHERE id = 1;
UPDATE projects SET is_confidential = TRUE WHERE id = 1;
UPDATE projects SET is_confidential = FALSE WHERE id = 2;
UPDATE project_tasks SET actual_hours = 10 WHERE id = 1;
UPDATE project_tasks SET actual_hours = 20 WHERE id = 2;
UPDATE project_tasks SET completed = TRUE WHERE id = 1;
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 3000000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 'HR Manager');
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 2;
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (2, 'Legal Compliance', 4, '2023-10-01');
UPDATE employees SET middle_name = 'Ann' WHERE id = 4;
UPDATE employees SET date_of_birth = '1985-05-15' WHERE id = 4;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
UPDATE departments SET contact_email = 'eng@company.com' WHERE id = 1;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE id = 2;
UPDATE departments SET contact_email = 'hr@company.com' WHERE id = 3;
UPDATE departments SET contact_email = 'fin@company.com' WHERE id = 4;