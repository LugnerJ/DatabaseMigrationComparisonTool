DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget_total NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline_date TIMESTAMP WITH TIME ZONE
);
INSERT INTO departments (department_id, department_name, cost_center_code) VALUES (1, 'Engineering', 'CC-100');
INSERT INTO departments (department_id, department_name, cost_center_code) VALUES (2, 'Operations', 'CC-200');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', '2019-03-22', 72000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie.b@corp.com', '2021-06-10', 95000.00, 2);
INSERT INTO projects (project_id, project_name, budget_total, status) VALUES (500, 'Cloud Migration', 50000.00, 'in-progress');
INSERT INTO projects (project_id, project_name, budget_total, status) VALUES (501, 'Data Warehouse', 75000.00, 'planning');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level) VALUES (1001, 500, 'AWS Setup', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level) VALUES (1002, 500, 'DB Replication', 102, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority_level) VALUES (1003, 501, 'Requirements Gathering', 103, 1);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_code ON departments(cost_center_code);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_emp_last_name ON employees(last_name);
CREATE INDEX idx_task_dead ON project_tasks(deadline_date);
CREATE INDEX idx_proj_client ON projects(client_name);
CREATE INDEX idx_emp_hire ON employees(hire_date);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority_level);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_proj_budget ON projects(budget_total);
CREATE INDEX idx_task_completed ON project_tasks(completed);
CREATE INDEX idx_emp_status ON employees(employment_status);
CREATE INDEX idx_proj_security ON projects(security_clearance_level);
CREATE INDEX idx_task_complexity ON project_tasks(complexity_rating);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);