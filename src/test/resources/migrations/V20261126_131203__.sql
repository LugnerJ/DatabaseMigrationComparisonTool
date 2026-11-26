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
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER DEFAULT 1,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_limit NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    effort_percentage INTEGER DEFAULT 100
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES 
('John', 'Doe', 'john.doe@corp.com', 75000.00, 'ENG'),
('Jane', 'Smith', 'jane.smith@corp.com', 82000.00, 'MKT'),
('Alice', 'Brown', 'alice.brown@corp.com', 95000.00, 'FIN'),
('Bob', 'Wilson', 'bob.wilson@corp.com', 68000.00, 'ENG'),
('Charlie', 'Davis', 'charlie.davis@corp.com', 72000.00, 'MKT');

INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES 
('Engineering', 'LOC-001', 500000.00),
('Marketing', 'LOC-002', 300000.00),
('Finance', 'LOC-003', 450000.00);

INSERT INTO projects (project_name, start_date, budget_limit, project_lead_id) VALUES 
('Cloud Migration', '2023-01-01', 150000.00, 1),
('Market Expansion', '2023-03-15', 100000.00, 2),
('Audit Project', '2023-06-01', 50000.00, 3);

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES 
(1, 'Infrastructure Setup', 40),
(1, 'Data Backup', 20),
(2, 'Campaign Strategy', 80),
(2, 'Social Media Setup', 30),
(3, 'Financial Review', 120);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50) DEFAULT 'Junior';
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Normal';
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE projects SET progress_percentage = 25 WHERE status = 'planned';
UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 50;

INSERT INTO project_members (project_id, employee_id, role_description) VALUES 
(1, 1, 'Lead Architect'),
(1, 4, 'Support Engineer'),
(2, 2, 'Marketing Lead'),
(2, 5, 'Content Creator'),
(3, 3, 'Audit Manager');

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_project_lead ON projects(project_lead_id);
CREATE INDEX idx_member_employee ON project_members(employee_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Dave', 'Miller', 'dave.miller@corp.com', 55000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Baker', 'eve.baker@corp.com', 62000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Young', 'frank.young@corp.com', 58000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'King', 'grace.king@corp.com', 71000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Scott', 'hank.scott@corp.com', 67000.00);

UPDATE employees SET department_code = 'ENG' WHERE employee_id > 5;
UPDATE projects SET complexity_score = 8 WHERE project_id = 1;
UPDATE projects SET complexity_score = 6 WHERE project_id = 2;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 2;

CREATE INDEX idx_employees_dept ON employees(department_code);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);

GRANT SELECT, INSERT ON employees TO project_manager;
GRANT SELECT ON project_tasks TO data_analyst;

COMMIT;