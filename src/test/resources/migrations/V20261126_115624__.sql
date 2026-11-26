DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    manager_employee_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_score INT DEFAULT 0,
    project_status VARCHAR(20) DEFAULT 'planned',
    total_estimated_hours INT,
    client_ref_id INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_start DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(12, 2),
    severity_level INT
);

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'Senior Lead');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'Developer');
INSERT INTO company_departments (dept_name, location_city, budget_allocation) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO projects (project_name, priority_score, total_estimated_hours) VALUES ('Migration Alpha', 10, 120);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_tasks (project_id, task_description, assigned_to, severity_level) VALUES (1, 'Initial Schema Design', 2, 5);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON project_tasks TO employee_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(is_completed);

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 'QA');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 'Lead');
INSERT INTO company_departments (dept_name, location_city, budget_allocation) VALUES ('HR', 'Munich', 100000.00);
INSERT INTO company_departments (dept_name, location_city, budget_allocation) VALUES ('Sales', 'Hamburg', 250000.00);
INSERT INTO projects (project_name, priority_score, total_estimated_hours) VALUES ('Beta Release', 8, 200);
INSERT INTO project_tasks (project_id, task_description, assigned_to, severity_level) VALUES (2, 'Testing UI', 1, 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, severity_level) VALUES (2, 'API Integration', 2, 4);

UPDATE employees SET salary_level = 5 WHERE first_name = 'Alice';
UPDATE projects SET project_status = 'in-progress' WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Tester');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 4, 'Manager');

DELETE FROM project_tasks WHERE severity_level = 0;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- End of migration script sequence --