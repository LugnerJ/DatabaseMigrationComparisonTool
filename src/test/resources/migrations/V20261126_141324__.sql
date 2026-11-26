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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (101, 'Cloud Migration', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (102, 'UI Revamp', '2023-02-15', 3, 'planned');

INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (2, 101, 2, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (3, 102, 3, 'Designer');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to) VALUES (1, 101, 'Setup DB', 1, 20, 15, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to) VALUES (2, 101, 'API Design', 2, 40, 0, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to) VALUES (3, 102, 'Wireframes', 1, 30, 10, 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN grade INTEGER;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Human Resources', 'Building D', 150000.00, 'HR-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (5, 'Finance', 'Building E', 400000.00, 'FIN-01');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 4, 70000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade) VALUES (5, 'Edward', 'Norton', 'edward@company.com', 5, 95000, 4);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status, description) VALUES (103, 'Global Expansion', '2023-06-01', 5, 'planned', 'Strategic expansion');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, description) VALUES (104, 'Training Program', '2023-07-01', 4, 'planned', 'Internal staff training');

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET description = 'Moving to AWS' WHERE project_id = 101;
UPDATE projects SET description = 'Redesign of Portal' WHERE project_id = 102;

UPDATE project_tasks SET notes = 'Crucial for infrastructure' WHERE task_id = 1;
UPDATE project_tasks SET notes = 'Work in progress' WHERE task_id = 2;
UPDATE project_tasks SET notes = 'Focus on accessibility' WHERE task_id = 3;

INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to, notes) VALUES (4, 103, 'Market Analysis', 1, 100, 0, 5, 'Analyze regional markets');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to, notes) VALUES (5, 104, 'Draft Syllabus', 2, 50, 0, 4, 'Consult with dept heads');

ALTER TABLE departments RENAME COLUMN location TO site_name;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO target_hours;

INSERT INTO departments (dept_id, dept_name, site_name, budget, internal_code) VALUES (6, 'Legal', 'Building F', 250000.00, 'LEG-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade, joined_date, phone_number) VALUES (6, 'Frank', 'Castle', 'frank@company.com', 6, 110000, 5, '2023-08-01', '555-0666');

UPDATE projects SET status = 'completed' WHERE project_id = 101;
UPDATE project_tasks SET actual_hours = 22 WHERE task_id = 1;

INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (4, 103, 5, 'Coordinator');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (5, 104, 4, 'Lead');

UPDATE employees SET salary = salary * 1.05 WHERE grade > 3;
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Engineering';

COMMIT;