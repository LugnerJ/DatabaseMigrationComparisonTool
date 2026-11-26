DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    location_code INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    office_floor INTEGER,
    emergency_contact VARCHAR(255),
    social_security_hash VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    documentation_url VARCHAR(500),
    tags VARCHAR(255)[]
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    audit_log TEXT,
    category VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Engineering', 500000, 'Alice Smith', 101);
INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Marketing', 250000, 'Bob Jones', 102);
INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Human Resources', 150000, 'Charlie Day', 103);
INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Finance', 300000, 'Diana Prince', 104);
INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Operations', 400000, 'Edward Nigma', 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 98000, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Mike', 'Ross', 'mike.ross@company.com', 2, 85000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Rachel', 'Zane', 'rachel.zane@company.com', 4, 92000, 'Financial Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Harvey', 'Specter', 'harvey.s@company.com', 4, 150000, 'CFO');

INSERT INTO projects (name, description, status, department_id, priority_level) VALUES ('Database Migration', 'Migrate to Postgres 16', 'In Progress', 1, 1);
INSERT INTO projects (name, description, status, department_id, priority_level) VALUES ('Q4 Marketing Plan', 'Target audience analysis', 'Planning', 2, 2);
INSERT INTO projects (name, description, status, department_id, priority_level) VALUES ('Budget Review', 'Fiscal year analysis', 'Draft', 4, 1);
INSERT INTO projects (name, description, status, department_id, priority_level) VALUES ('Staffing Expansion', 'Recruitment strategy', 'Active', 3, 3);
INSERT INTO projects (name, description, status, department_id, priority_level) VALUES ('Data Warehouse', 'Centralizing logs', 'Pending', 1, 2);

INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 3, 'Lead Analyst');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (3, 4, 'Financial Reviewer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (5, 5, 'Strategic Oversight');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score, category) VALUES (1, 'Schema Creation', 1, 40, 8, 'Development');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score, category) VALUES (1, 'User Permissions', 2, 10, 5, 'Security');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score, category) VALUES (2, 'Market Survey', 3, 20, 6, 'Analysis');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score, category) VALUES (3, 'Audit Fiscal Report', 4, 30, 9, 'Compliance');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score, category) VALUES (5, 'Cloud Setup', 1, 50, 10, 'Infrastructure');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;

UPDATE employees SET middle_name = 'Middle' WHERE id = 1;
UPDATE projects SET version_number = 2 WHERE id = 1;
UPDATE project_tasks SET priority_status = 'High' WHERE id = 1;
UPDATE departments SET internal_code = 'ENG-001' WHERE id = 1;
UPDATE project_members SET hours_allocated = 100 WHERE project_id = 1 AND employee_id = 1;

INSERT INTO departments (name, budget, manager_name, location_code) VALUES ('Research', 600000, 'Tesla', 201);
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alan', 'Turing', 'alan.t@company.com', 6, 120000, 'Researcher');
INSERT INTO projects (name, description, status, department_id, priority_level) VALUES ('Quantum Computing', 'Next gen research', 'Discovery', 6, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, complexity_score, category) VALUES (6, 'Algorithm Design', 6, 100, 10, 'Research');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (6, 6, 'Lead Researcher');

ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;

UPDATE departments SET audit_timestamp = CURRENT_TIMESTAMP WHERE id > 0;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id > 0;
UPDATE projects SET last_review_date = CURRENT_DATE WHERE id > 0;
UPDATE project_tasks SET verification_status = TRUE WHERE id > 0;
UPDATE project_members SET approval_required = FALSE WHERE project_id > 0;

SELECT count(*) FROM employees;
SELECT sum(budget) FROM departments;
SELECT avg(salary) FROM employees;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);

ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_extension INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;

COMMIT;