DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS worker_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT,
    status VARCHAR(50),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    description TEXT,
    priority INT,
    assigned_to INT,
    deadline TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(100),
    notes TEXT,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT, UPDATE(is_completed, actual_hours, notes) ON project_tasks TO worker_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (5001, 'Migration Alpha', '2023-01-01', '2023-12-31', 101, 'Active');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline, estimated_hours, actual_hours, is_completed, created_by) 
VALUES (9001, 5001, 'Setup Database', 'Initialize base tables', 1, 102, '2023-02-01 17:00:00', 40, 35, TRUE, 'Admin');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline, estimated_hours, actual_hours, is_completed, created_by) 
VALUES (9002, 5001, 'Define Schema', 'Create complex indices', 2, 102, '2023-03-01 17:00:00', 20, 0, FALSE, 'Admin');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline, estimated_hours, actual_hours, is_completed, created_by) 
VALUES (9003, 5001, 'Write Migrations', 'Draft SQL migration scripts', 1, 101, '2023-04-01 17:00:00', 60, 10, FALSE, 'Admin');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline, estimated_hours, actual_hours, is_completed, created_by) 
VALUES (9004, 5001, 'Audit Security', 'Review user roles', 3, 101, '2023-05-01 17:00:00', 10, 0, FALSE, 'Admin');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET cost_center = 'CC-99' WHERE project_id = 5001;
UPDATE project_tasks SET impact_level = 'HIGH' WHERE task_id = 9001;
UPDATE project_tasks SET impact_level = 'MEDIUM' WHERE task_id = 9002;
UPDATE project_tasks SET impact_level = 'HIGH' WHERE task_id = 9003;
UPDATE project_tasks SET impact_level = 'LOW' WHERE task_id = 9004;