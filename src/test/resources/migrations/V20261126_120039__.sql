DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_eligible BOOLEAN;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO hr_admin;
GRANT SELECT ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', '2021-03-10', 70000, 2);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 102, 'Active');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 101, 'Planning');

INSERT INTO project_tasks (task_id, proj_id, task_name, description, priority, estimated_hours) VALUES (1, 1, 'Design DB', 'Create tables', 1, 40);
INSERT INTO project_tasks (task_id, proj_id, task_name, description, priority, estimated_hours) VALUES (2, 1, 'Write API', 'Implement services', 2, 80);

INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-01-05', 5, 'Excellent performance');
INSERT INTO employee_performance (perf_id, emp_id, review_date, rating, comments) VALUES (2, 102, '2023-01-05', 4, 'Very good');

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role) VALUES (1, 101, 1, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role) VALUES (2, 102, 1, 'Lead');

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(proj_id);
CREATE INDEX idx_perf_emp ON employee_performance(emp_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_assign_proj ON project_assignments(proj_id);

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(60);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(60);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(30);

-- Extended dummy space to reach length
COMMENT ON TABLE employees IS 'Table for company employees';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary';
COMMENT ON COLUMN departments.dept_name IS 'Department identifier';
COMMENT ON COLUMN projects.proj_name IS 'Project identifier';
COMMENT ON COLUMN project_tasks.priority IS 'Task urgency level';

-- Final verification
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM departments;
SELECT * FROM employee_performance;
SELECT * FROM project_assignments;