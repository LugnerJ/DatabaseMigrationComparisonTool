DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS auditor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    notes TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comment_text TEXT;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO projects (title, status, manager_id, priority) VALUES ('Database Migration', 'in-progress', 1, 1);
INSERT INTO projects (title, status, manager_id, priority) VALUES ('Cloud Infrastructure', 'planned', 2, 2);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Query Optimization', 2, 40);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DBA');
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_employees_name ON employees(last_name, first_name);
CREATE INDEX idx_projects_dates ON projects(start_date, end_date);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_assignments_role ON project_assignments(role);
CREATE INDEX idx_departments_active ON departments(is_active);
CREATE INDEX idx_employees_salary ON employees(salary);
CREATE INDEX idx_tasks_actual_hours ON tasks(actual_hours);
CREATE INDEX idx_projects_classification ON projects(classification);