DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(20, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN,
    client_name VARCHAR(255),
    created_by_user VARCHAR(100),
    updated_by_user VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    access_level INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    severity_level INT,
    hours_estimated NUMERIC(5, 2),
    hours_actual NUMERIC(5, 2),
    notes TEXT,
    milestone_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO junior_dev;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Bob', 'Wilson', 'bob.wilson@corp.com', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@corp.com', 81000.00);

INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Engineering', 'New York', 500000.00, 2);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Marketing', 'London', 250000.00, 1);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Sales', 'Tokyo', 300000.00, 5);

INSERT INTO projects (project_name, description, status, budget_allocated) VALUES ('Migration Alpha', 'System database migration', 'IN_PROGRESS', 50000.00);
INSERT INTO projects (project_name, description, status, budget_allocated) VALUES ('Beta Release', 'Customer portal update', 'PLANNING', 75000.00);
INSERT INTO projects (project_name, description, status, budget_allocated) VALUES ('Gamma Research', 'AI algorithm development', 'RESEARCH', 120000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_to, severity_level) VALUES (1, 'Schema design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, severity_level) VALUES (1, 'Data import script', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, severity_level) VALUES (2, 'Frontend integration', 3, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, severity_level) VALUES (2, 'API documentation', 4, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, severity_level) VALUES (3, 'Core research', 5, 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1;
UPDATE project_tasks SET notes = 'Completed on time' WHERE completed = TRUE;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (6, 'Eve', 'White', 'eve.white@corp.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (7, 'Frank', 'Green', 'frank.green@corp.com', 72000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (8, 'Grace', 'Black', 'grace.black@corp.com', 88000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (9, 'Hank', 'Yellow', 'hank.yellow@corp.com', 79000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (10, 'Ivy', 'Purple', 'ivy.purple@corp.com', 91000.00);

ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN can_edit_budget BOOLEAN DEFAULT FALSE;