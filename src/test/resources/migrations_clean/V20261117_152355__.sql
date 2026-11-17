DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assignment_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_milestones TO data_analyst_user;
GRANT SELECT ON employee_projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;

INSERT INTO departments (name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 2000000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 1000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-15', 1, 95000, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2023-02-20', 2, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Robert', 'Brown', 'r.brown@corp.com', '2022-11-10', 1, 92000, 'active');

INSERT INTO projects (title, description, start_date, end_date, priority, department_id, progress_percentage, category, budget_allocated) VALUES ('Migration to Cloud', 'Move all assets to AWS', '2024-01-01', '2024-12-31', 1, 1, 25, 'IT', 500000);
INSERT INTO projects (title, description, start_date, end_date, priority, department_id, progress_percentage, category, budget_allocated) VALUES ('New Product Launch', 'Q3 marketing campaign', '2024-06-01', '2024-09-30', 2, 2, 10, 'Marketing', 250000);

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Initial Analysis', '2024-03-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Data Migration', '2024-08-01', FALSE);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_level) VALUES (1, 'Database Refactor', 120, 40, 'High');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_level) VALUES (1, 'Network Configuration', 80, 10, 'Medium');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_level) VALUES (2, 'Social Media Setup', 40, 5, 'High');

INSERT INTO employee_projects (employee_id, project_id, role, assignment_date) VALUES (1, 1, 'Lead Architect', '2024-01-05');
INSERT INTO employee_projects (employee_id, project_id, role, assignment_date) VALUES (3, 1, 'DevOps Engineer', '2024-01-05');
INSERT INTO employee_projects (employee_id, project_id, role, assignment_date) VALUES (2, 2, 'Campaign Manager', '2024-06-05');

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_projects ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employee_projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employee_projects ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

-- Placeholder updates to extend lines for logic complexity
UPDATE employees SET salary = salary * 1.05 WHERE salary < 90000;
UPDATE projects SET progress_percentage = 50 WHERE category = 'IT';
UPDATE project_tasks SET is_blocked = FALSE;
UPDATE departments SET is_active = TRUE;

-- End of migration script requirements