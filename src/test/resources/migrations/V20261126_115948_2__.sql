DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    assigned_to INTEGER,
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES 
('John', 'Doe', 'john.doe@corp.com', 75000, 'Developer'),
('Jane', 'Smith', 'jane.smith@corp.com', 85000, 'Designer'),
('Robert', 'Brown', 'robert.brown@corp.com', 95000, 'Manager'),
('Alice', 'Johnson', 'alice.j@corp.com', 72000, 'Analyst'),
('Charlie', 'Davis', 'charlie.d@corp.com', 68000, 'Developer'),
('Diana', 'Evans', 'diana.e@corp.com', 90000, 'Architect'),
('Eve', 'Foster', 'eve.f@corp.com', 71000, 'QA');

INSERT INTO departments (dept_name, location_city) VALUES 
('Engineering', 'New York'),
('Design', 'London'),
('Management', 'Berlin');

INSERT INTO projects (project_name, budget, status) VALUES 
('Alpha Migration', 50000.00, 'active'),
('Beta Refactor', 75000.00, 'in_progress'),
('Gamma Analytics', 120000.00, 'planned');

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES 
(1, 'Setup DB schemas', 10),
(1, 'Migrate User Tables', 20),
(2, 'Refactor API Gateway', 40),
(2, 'Optimize Cache', 15),
(3, 'Data Pipeline Ingestion', 50),
(3, 'Report Dashboard', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

CREATE VIEW active_employee_projects AS 
SELECT e.first_name, e.last_name, p.project_name 
FROM employees e 
JOIN project_members pm ON e.employee_id = pm.employee_id 
JOIN projects p ON pm.project_id = p.project_id 
WHERE e.is_active = TRUE;

CREATE VIEW high_budget_projects AS 
SELECT project_name, budget 
FROM projects 
WHERE budget > 80000;

UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Developer';
UPDATE projects SET status = 'completed' WHERE end_date < CURRENT_DATE;
DELETE FROM project_tasks WHERE completed = TRUE AND created_at < CURRENT_DATE - INTERVAL '365 days';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_logs (event_name, user_name) VALUES ('Initial Database Migration', 'admin');
INSERT INTO audit_logs (event_name, user_name) VALUES ('Schema Initialization', 'admin');
INSERT INTO audit_logs (event_name, user_name) VALUES ('User Permission Setup', 'admin');
INSERT INTO audit_logs (event_name, user_name) VALUES ('Data Seeding Completed', 'admin');

ALTER TABLE project_tasks ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN lead_manager_id INTEGER;

COMMENT ON TABLE employees IS 'Table for storing corporate staff information';
COMMENT ON TABLE projects IS 'Table for managing project lifecycles';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.budget IS 'Approved project budget';