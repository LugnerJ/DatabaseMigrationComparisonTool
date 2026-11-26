DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    priority INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    hours_allocated INTEGER
);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'San Francisco', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 95000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 2, 'Active');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority) VALUES (1, 'Database Setup', 1, '2023-02-01', 1);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO app_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);

COMMENT ON TABLE departments IS 'Stores organizational departments';
COMMENT ON TABLE employees IS 'Stores employee records';
COMMENT ON TABLE projects IS 'Stores project metadata';
COMMENT ON TABLE project_tasks IS 'Stores granular tasks for projects';
COMMENT ON TABLE project_assignments IS 'Stores relations between projects and employees';

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_assignments;