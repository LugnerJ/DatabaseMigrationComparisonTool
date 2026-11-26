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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'OPEN',
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    complexity_score INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 'ENG');
INSERT INTO projects (project_name, start_date, assigned_dept_id) VALUES ('Alpha Deployment', '2023-01-01', 1);
INSERT INTO project_tasks (task_name, project_id) SELECT 'Database Schema Setup', project_id FROM projects WHERE project_name = 'Alpha Deployment';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_employee ON project_tasks(assigned_to_employee_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_dept ON employees(department_code);
CREATE INDEX idx_proj_manager ON projects(project_manager_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_emp_salary ON employees(salary);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_proj_priority ON projects(priority_level);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_task_created ON project_tasks(created_at);
CREATE INDEX idx_dept_cost_center ON departments(cost_center_id);
CREATE INDEX idx_proj_risk ON projects(risk_level);
CREATE INDEX idx_emp_hire ON employees(hire_date);
CREATE INDEX idx_proj_end ON projects(end_date);
CREATE INDEX idx_task_complexity ON project_tasks(complexity_score);
CREATE INDEX idx_member_joined ON project_members(joined_date);
CREATE INDEX idx_dept_email ON departments(internal_email);
CREATE INDEX idx_emp_last ON employees(last_name);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_actual ON project_tasks(actual_hours);
CREATE INDEX idx_tasks_est ON project_tasks(estimated_hours);
CREATE INDEX idx_emp_active ON employees(is_active);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_projects_dept ON projects(assigned_dept_id);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_member_role ON project_members(role_description);
CREATE INDEX idx_emp_tax ON employees(tax_id);
CREATE INDEX idx_projects_sponsor ON projects(sponsor_name);
CREATE INDEX idx_tasks_completion ON project_tasks(completion_date);
CREATE INDEX idx_tasks_blocker ON project_tasks(blocker_reason);
CREATE INDEX idx_emp_phone ON employees(phone_number);
CREATE INDEX idx_dept_ext ON departments(phone_extension);
CREATE INDEX idx_projects_notes ON projects(notes);
CREATE INDEX idx_tasks_name ON project_tasks(task_name);
CREATE INDEX idx_emp_first ON employees(first_name);