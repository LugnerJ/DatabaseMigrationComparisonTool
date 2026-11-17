DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    status TEXT DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    severity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget_allocation) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'a.brown@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'White', 'b.white@company.com', 3, '2022-06-10', 65000);

INSERT INTO projects (title, description, start_date, priority, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', 3, 1);
INSERT INTO projects (title, description, start_date, priority, manager_id) VALUES ('HR Portal Upgrade', 'Update employee self service', '2023-02-01', 2, 3);
INSERT INTO projects (title, description, start_date, priority, manager_id) VALUES ('Brand Refresh', 'New logo and assets', '2023-04-01', 1, 4);

INSERT INTO tasks (project_id, assigned_to, title, due_date, estimated_hours, severity_level) VALUES (1, 1, 'Analyze Infrastructure', '2023-01-15', 40, 5);
INSERT INTO tasks (project_id, assigned_to, title, due_date, estimated_hours, severity_level) VALUES (1, 2, 'Setup AWS environment', '2023-02-15', 80, 4);
INSERT INTO tasks (project_id, assigned_to, title, due_date, estimated_hours, severity_level) VALUES (2, 3, 'Draft Requirements', '2023-02-10', 20, 3);
INSERT INTO tasks (project_id, assigned_to, title, due_date, estimated_hours, severity_level) VALUES (3, 4, 'Create Vector Assets', '2023-04-20', 30, 2);

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Initial analysis looks good.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 2, 'Infrastructure plan is ready.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (3, 3, 'Need feedback from stakeholders.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Cloud Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Creative Lead');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN street_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

COMMENT ON TABLE employees IS 'Core employee directory';
COMMENT ON TABLE projects IS 'List of all active and historical projects';
COMMENT ON TABLE tasks IS 'Individual work units for projects';

SELECT * FROM employees WHERE salary > 75000;
SELECT p.title, e.first_name, e.last_name FROM projects p JOIN employees e ON p.manager_id = e.employee_id;
SELECT t.title, c.content FROM tasks t LEFT JOIN task_comments c ON t.task_id = c.task_id;
SELECT d.name, SUM(e.salary) as total_dept_salary FROM departments d JOIN employees e ON d.department_id = e.department_id GROUP BY d.name;

UPDATE employees SET salary = salary * 1.05 WHERE status = 'active';
UPDATE tasks SET completed = TRUE WHERE due_date < CURRENT_DATE;
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget_allocation = budget_allocation * 1.1 WHERE code = 'ENG';