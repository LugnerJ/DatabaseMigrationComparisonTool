DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    budget_allocated INTEGER,
    notes TEXT,
    location VARCHAR(200)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    created_by INTEGER REFERENCES employees(id),
    difficulty_score INTEGER,
    description TEXT
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    joined_date DATE,
    access_level INTEGER
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_user_alpha;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_beta;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_contributed INTEGER DEFAULT 0;

INSERT INTO departments (name, code, internal_code) VALUES ('Engineering', 'ENG', 'ENG-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Human Resources', 'HR', 'HR-001');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, 'Lead Architect');

INSERT INTO projects (title, status, priority, budget_allocated) 
VALUES ('Cloud Migration', 'IN_PROGRESS', 1, 500000);

INSERT INTO tasks (project_id, name, difficulty_score, severity_level) 
VALUES (1, 'Refactor Auth Module', 8, 'HIGH');

INSERT INTO task_assignments (task_id, employee_id, role_description) 
VALUES (1, 1, 'Primary Backend Logic');

INSERT INTO project_members (project_id, employee_id, joined_date, access_level) 
VALUES (1, 1, '2023-01-01', 5);

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Developer';
UPDATE projects SET status = 'COMPLETED' WHERE budget_allocated < 100000;
UPDATE tasks SET is_completed = TRUE WHERE name LIKE 'Refactor%';
UPDATE departments SET is_active = FALSE WHERE code = 'ARCHIVED';

DELETE FROM task_assignments WHERE role_description = 'Temporary';
DELETE FROM project_members WHERE access_level = 0;
DELETE FROM employees WHERE email = 'old.employee@corp.com';

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title)
SELECT 'Temp', 'User', 'temp@corp.com', 2, 40000, 'Intern'
WHERE NOT EXISTS (SELECT 1 FROM employees WHERE email = 'temp@corp.com');

ALTER TABLE departments ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE tasks ALTER COLUMN severity_level SET DEFAULT 'MEDIUM';
ALTER TABLE projects ALTER COLUMN notes SET DATA TYPE VARCHAR(2000);
ALTER TABLE project_members ALTER COLUMN access_level SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);

-- Extended sequence of operations to ensure length requirement and logical consistency
INSERT INTO departments (name, code, internal_code) VALUES ('Operations', 'OPS', 'OPS-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Sales', 'SLS', 'SLS-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Marketing', 'MKT', 'MKT-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Legal', 'LEG', 'LEG-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Support', 'SUP', 'SUP-001');
INSERT INTO departments (name, code, internal_code) VALUES ('QA', 'QAS', 'QAS-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Finance', 'FIN', 'FIN-001');
INSERT INTO departments (name, code, internal_code) VALUES ('Research', 'R&D', 'RND-001');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'a.brown@corp.com', 2, 60000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'White', 'b.white@corp.com', 3, 55000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Black', 'c.black@corp.com', 4, 70000, 'Analyst');

ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50) DEFAULT 'Global';