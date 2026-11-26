DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocation INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO staff_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-07-10', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Brown', 'bob.b@corp.com', '2022-05-05', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Charlie', 'Davis', 'charlie.d@corp.com', '2018-11-20', 75000);

INSERT INTO projects (department_id, title, description, start_date, budget_allocation) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 100000);
INSERT INTO projects (department_id, title, description, start_date, budget_allocation) VALUES (1, 'AI Bot', 'Implement AI chatbot for support', '2023-06-01', 50000);
INSERT INTO projects (department_id, title, description, start_date, budget_allocation) VALUES (3, 'Summer Campaign', 'Social media marketing push', '2023-04-01', 30000);

INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (1, 1, 'Setup VPC', 'Completed', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (1, 2, 'Define IAM roles', 'In Progress', 1, '2023-02-15');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (2, 1, 'Model Training', 'Not Started', 2, '2023-07-01');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (3, 4, 'Design Ads', 'In Progress', 3, '2023-05-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (1, 2, 'Finalize Audit', 'Pending', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (2, 1, 'Data Cleaning', 'Completed', 2, '2023-06-15');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (3, 4, 'Review Metrics', 'Pending', 3, '2023-05-15');

ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;

UPDATE projects SET priority_level = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET priority_level = 2 WHERE title = 'AI Bot';
UPDATE projects SET priority_level = 3 WHERE title = 'Summer Campaign';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Marketing Lead');

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE departments RENAME COLUMN name TO department_name;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Eve', 'White', 'eve.w@corp.com', '2023-01-01', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Frank', 'Black', 'frank.b@corp.com', '2023-02-01', 98000);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Define IAM roles';

ALTER TABLE projects ADD COLUMN category VARCHAR(50);

INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (2, 2, 'Validation', 'Pending', 1, '2023-08-01');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (2, 5, 'Reporting', 'Pending', 2, '2023-08-15');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;

UPDATE departments SET description = 'All software and hardware development' WHERE department_name = 'Engineering';
UPDATE departments SET description = 'Recruitment and benefits' WHERE department_name = 'Human Resources';

ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (3, 4, 'Launch Ads', 'Pending', 1, '2023-06-01');
INSERT INTO project_tasks (project_id, assignee_id, task_name, status, priority, due_date) VALUES (1, 1, 'Backup DB', 'Pending', 1, '2023-04-01');

ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 6, 'Junior Dev');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Lead Scientist');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';

COMMIT;