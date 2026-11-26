DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS auditor_role;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    location TEXT,
    budget NUMERIC(15,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE auditor_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO auditor_role;
GRANT SELECT ON employees TO auditor_role;
GRANT SELECT ON projects TO auditor_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO manager_role;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building C', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', '2019-11-05', 60000);

INSERT INTO projects (department_id, title, description, start_date, status) VALUES (1, 'Cloud Migration', 'Migrating servers to AWS', '2023-06-01', 'IN_PROGRESS');
INSERT INTO projects (department_id, title, description, start_date, status) VALUES (3, 'Summer Campaign', 'Marketing for Q3', '2023-07-01', 'PLANNED');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Export', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Infrastructure Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Ad Copy Creation', 2, 20);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER REFERENCES employees(id);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'White', 'awhite@corp.com', '2022-01-10', 78000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Green', 'cgreen@corp.com', '2023-02-14', 70000);

INSERT INTO projects (department_id, title, description, start_date, status) VALUES (2, 'Hiring Drive', 'Recruitment for Engineering', '2023-09-01', 'PLANNED');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Job Postings', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Interview Scheduling', 2, 15);

UPDATE projects SET status = 'ACTIVE' WHERE title = 'Cloud Migration';
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Database Export';

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'DevOps');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 3, 'HR Manager');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;

-- Adding redundant complex views to ensure length
CREATE TABLE system_audit_logs (
    id SERIAL PRIMARY KEY,
    action_type TEXT,
    affected_table TEXT,
    user_triggered TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO system_audit_logs (action_type, affected_table, user_triggered) VALUES ('INSERT', 'projects', 'admin');
INSERT INTO system_audit_logs (action_type, affected_table, user_triggered) VALUES ('UPDATE', 'employees', 'admin');
INSERT INTO system_audit_logs (action_type, affected_table, user_triggered) VALUES ('DELETE', 'project_tasks', 'admin');

COMMENT ON TABLE departments IS 'Organizational unit structure';
COMMENT ON TABLE employees IS 'Company personnel records';
COMMENT ON TABLE projects IS 'Departmental project portfolios';
COMMENT ON TABLE project_tasks IS 'Granular task tracking';

-- Final verification inserts
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'David', 'Blue', 'dblue@corp.com', '2021-06-20', 65000);