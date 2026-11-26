DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role VARCHAR(50),
    assigned_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(200),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'London', 1000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 2500000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2019-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, '2021-06-10', 65000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_allocated) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress', 500000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_allocated) VALUES (502, 'Office Renovation', '2023-05-01', '2023-08-30', 103, 'Completed', 150000.00);

INSERT INTO project_members (member_id, project_id, emp_id, role, assigned_date) VALUES (1, 501, 102, 'Lead Developer', '2023-01-05');
INSERT INTO project_members (member_id, project_id, emp_id, role, assigned_date) VALUES (2, 501, 101, 'Project Manager', '2023-01-01');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline) VALUES (1001, 501, 'Design Architecture', 'Design the new cloud infrastructure', 1, 102, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline) VALUES (1002, 501, 'Setup DB', 'Initialize PostgreSQL clusters', 2, 101, '2023-04-01 17:00:00');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE projects SET progress_percentage = 45 WHERE project_id = 501;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_members SET hours_worked = 120 WHERE member_id = 1;

INSERT INTO departments (dept_id, dept_name, location, budget, contact_email) VALUES (4, 'Sales', 'Berlin', 3000000.00, 'sales@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, seniority_level) VALUES (104, 'Bob', 'Wilson', 'bob.w@corp.com', 4, '2022-02-20', 70000.00, 'Mid');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_allocated, progress_percentage) VALUES (503, 'Q4 Sales Growth', '2023-10-01', '2023-12-31', 104, 'Planned', 200000.00, 0);
INSERT INTO project_members (member_id, project_id, emp_id, role, assigned_date, hours_worked) VALUES (3, 503, 104, 'Team Lead', '2023-10-01', 0);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, deadline, estimated_hours) VALUES (1003, 503, 'Strategy Prep', 'Prepare Q4 sales strategy', 1, 104, '2023-10-15 17:00:00', 20);

ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN budget_allocated TO total_budget;
ALTER TABLE departments RENAME COLUMN location TO city;
ALTER TABLE project_tasks RENAME COLUMN description TO details;
ALTER TABLE project_members RENAME COLUMN assigned_date TO joined_project_at;

UPDATE employees SET seniority_level = 'Senior' WHERE emp_id = 104;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 503;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 1003;
UPDATE project_members SET hours_worked = 5 WHERE member_id = 3;
UPDATE departments SET contact_email = 'sales_dept@corp.com' WHERE dept_id = 4;

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, joined_at, salary, seniority_level) VALUES (105, 'Charlie', 'Brown', 'c.brown@corp.com', 3, '2023-01-01', 55000.00, 'Junior');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, total_budget, progress_percentage) VALUES (504, 'Social Media Campaign', '2023-11-01', '2024-02-01', 105, 'Planned', 50000.00, 0);
INSERT INTO project_members (member_id, project_id, emp_id, role, joined_project_at, hours_worked) VALUES (4, 504, 105, 'Content Creator', '2023-11-01', 0);
INSERT INTO project_tasks (task_id, project_id, task_name, details, priority, assigned_to, deadline, estimated_hours) VALUES (1004, 504, 'Draft Content', 'Create catchy ad copy', 3, 105, '2023-11-10 17:00:00', 15);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET total_budget = total_budget * 1.10 WHERE status = 'Planned';
UPDATE project_tasks SET priority = 1 WHERE estimated_hours > 30;
UPDATE project_members SET hours_worked = hours_worked + 10 WHERE role = 'Lead Developer';
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Marketing';