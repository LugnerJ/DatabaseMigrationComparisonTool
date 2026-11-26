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
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_code VARCHAR(10),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20),
    priority INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    difficulty_level INT,
    dependency_task_id INT
);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'D01', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000.00, 'D02', TRUE, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 95000.00, 'D01', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments (name, location, manager_id) VALUES ('Engineering', 'Building A', 3);
INSERT INTO departments (name, location, manager_id) VALUES ('Marketing', 'Building B', 1);
INSERT INTO projects (title, start_date, end_date, budget, department_id, status, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 1, 'Active', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, difficulty_level) VALUES (1, 'Setup AWS', 1, '2023-02-01', 40, 35, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, difficulty_level) VALUES (1, 'Migrate DB', 2, '2023-03-01', 80, 75, 5);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;

CREATE INDEX idx_emp_dept ON employees(department_code);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_emp ON project_tasks(assigned_to);
CREATE INDEX idx_projects_dept ON projects(department_id);
CREATE INDEX idx_members_proj ON project_members(project_id);
CREATE INDEX idx_members_emp ON project_members(employee_id);
CREATE INDEX idx_tasks_proj ON project_tasks(project_id);
CREATE INDEX idx_emp_hired ON employees(hire_date);
CREATE INDEX idx_proj_priority ON projects(priority);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_employees_active ON employees(active);
CREATE INDEX idx_tasks_archived ON project_tasks(archived);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_projects_title ON projects(title);
CREATE INDEX idx_employees_last_name ON employees(last_name);
CREATE INDEX idx_employees_first_name ON employees(first_name);