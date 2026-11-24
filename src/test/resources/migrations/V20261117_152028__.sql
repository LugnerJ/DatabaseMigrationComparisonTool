DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT ON departments TO hr_admin;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Chicago', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', 'in-progress');
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (2, 'Data Security Audit', '2023-06-01', 'planned');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, estimated_hours) VALUES (500, 1, 'Refactor API endpoints', 101, 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, estimated_hours) VALUES (501, 1, 'Database optimization', 102, 2, 20);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2, 102, '2023-12-01', 4, 'Solid technical contribution');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (2, 102, 1, 'Database Administrator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;