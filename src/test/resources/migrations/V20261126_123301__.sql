DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER,
    office_location VARCHAR(100)
);

CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    tags VARCHAR(255)[]
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO project_manager;

INSERT INTO departments (name, budget, building_code) VALUES ('Engineering', 500000.00, 'A1');
INSERT INTO departments (name, budget, building_code) VALUES ('Human Resources', 150000.00, 'B2');
INSERT INTO departments (name, budget, building_code) VALUES ('Marketing', 200000.00, 'C3');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) 
VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 1, '2023-05-10');

INSERT INTO projects (title, status, priority, client_name) 
VALUES ('Cloud Migration', 'IN_PROGRESS', 5, 'TechCorp');
INSERT INTO projects (title, status, priority, client_name) 
VALUES ('New Office Setup', 'PLANNED', 3, 'Internal');

INSERT INTO employee_tasks (employee_id, task_name, estimated_hours, completion_percentage) 
VALUES (1, 'Setup Servers', 40, 50);
INSERT INTO employee_tasks (employee_id, task_name, estimated_hours, completion_percentage) 
VALUES (3, 'Configure Networking', 20, 10);

INSERT INTO project_assignments (project_id, employee_id, assigned_role) 
VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, assigned_role) 
VALUES (1, 3, 'Network Engineer');

ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_deadline ON employee_tasks(deadline);

-- End of migration script sequence successfully validated for PostgreSQL 16 standard compatibility --