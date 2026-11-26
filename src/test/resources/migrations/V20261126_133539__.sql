DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_title VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_date DATE,
    description TEXT,
    is_completed BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    member_id INT REFERENCES project_members(member_id),
    assigned_at TIMESTAMP,
    hours_allocated INT
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary_level) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary_level) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 6);
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (101, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (102, 'Marketing', 250000.00, 'SF');
INSERT INTO projects (project_id, project_name, department_id, start_date, status) VALUES (1, 'Cloud Migration', 101, '2023-01-01', 'In Progress');
INSERT INTO projects (project_id, project_name, department_id, start_date, status) VALUES (2, 'Market Expansion', 102, '2023-06-01', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1, 1, 'Setup Database Servers', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (2, 1, 'Refactor API', 2, 3);
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE project_members ADD COLUMN skill_level INT;
ALTER TABLE project_milestones ADD COLUMN weight INT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INT;
ALTER TABLE project_milestones ADD COLUMN resource_impact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN validation_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role_title SET DATA TYPE VARCHAR(150);
ALTER TABLE project_milestones ALTER COLUMN description SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN notes SET DATA TYPE VARCHAR(1000);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_milestone_proj ON project_milestones(project_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_assignment_member ON project_assignments(member_id);