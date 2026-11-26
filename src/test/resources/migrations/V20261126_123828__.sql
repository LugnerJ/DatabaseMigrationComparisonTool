DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    hours_estimated NUMERIC(5, 2),
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 85000, 'Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 70000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-01-05', 75000, 'HR Coordinator');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', '2020-11-11', 80000, 'Sales Representative');

INSERT INTO projects (department_id, title, start_date, end_date, status, priority, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'in-progress', 1, 'Migrate servers to AWS');
INSERT INTO projects (department_id, title, start_date, end_date, status, priority, description) VALUES (2, 'Social Media Campaign', '2023-02-01', '2023-06-01', 'planned', 2, 'Boost brand awareness');
INSERT INTO projects (department_id, title, start_date, end_date, status, priority, description) VALUES (3, 'Internal Portal Update', '2023-03-01', '2023-09-01', 'planned', 3, 'Upgrade HR portal');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, completed, hours_estimated) VALUES (1, 1, 'Analyze dependencies', '2023-01-15', TRUE, 20.00);
INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, completed, hours_estimated) VALUES (1, 2, 'Setup staging environment', '2023-02-01', FALSE, 40.00);
INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, completed, hours_estimated) VALUES (2, 3, 'Create ad copies', '2023-02-15', FALSE, 15.50);
INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, completed, hours_estimated) VALUES (3, 4, 'Gather requirements', '2023-03-15', FALSE, 10.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_project_members_employee ON project_members(employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_employees_email ON employees(email);

UPDATE projects SET progress_percentage = 50 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE project_tasks SET priority_level = 'high' WHERE due_date < CURRENT_DATE + INTERVAL '7 days';
UPDATE departments SET office_location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE code = 'MKT';
UPDATE departments SET office_location = 'Building C' WHERE code = 'HR';
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE hours_estimated > 30;
UPDATE project_members SET hours_allocated = 100.00 WHERE role = 'Lead';
UPDATE employees SET personal_phone = '555-0101' WHERE id = 1;
UPDATE employees SET personal_phone = '555-0102' WHERE id = 2;
UPDATE employees SET personal_phone = '555-0103' WHERE id = 3;
UPDATE employees SET emergency_contact = 'Jane Smith' WHERE id = 1;
UPDATE departments SET cost_center_id = 'CC-001' WHERE code = 'ENG';
UPDATE projects SET security_level = 'confidential' WHERE id = 1;
UPDATE project_tasks SET created_by_user = 'admin' WHERE id = 1;
UPDATE project_members SET is_active_member = FALSE WHERE project_id = 2 AND employee_id = 3;
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE projects SET manager_id = 4 WHERE id = 3;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN code SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 'medium';
ALTER TABLE project_members ALTER COLUMN is_active_member SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN security_level SET DEFAULT 'public';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;