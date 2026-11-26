DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    task_notes TEXT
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

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2022-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2022-02-01', 85000);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 2, '2023-02-01', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Configure Load Balancer', 2, '2023-03-01', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead Developer');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Write Documentation', 1, '2023-12-01', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Code Review', 2, '2023-11-15', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Unit Testing', 1, '2023-11-20', 15);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Deployment', 2, '2023-12-15', 8);

ALTER TABLE employees RENAME COLUMN notes TO bio;
ALTER TABLE projects RENAME COLUMN description TO details;

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.b@example.com', 2, '2023-05-01', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'bob.w@example.com', 2, '2023-06-01', 62000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 1, '2023-07-01', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana.e@example.com', 1, '2023-08-01', 72000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Foster', 'edward.f@example.com', 2, '2023-09-01', 55000);

INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, status, category) VALUES ('Internal Portal', '2023-06-01', '2024-06-01', 2, 2, 'Planning', 'Web');
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, status, category) VALUES ('Security Audit', '2023-10-01', '2024-01-01', 1, 1, 'Planning', 'Security');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (2, 'Design Architecture', 3, '2023-07-01', 30, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (2, 'Setup DB', 4, '2023-08-01', 20, 4);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (3, 'Risk Analysis', 5, '2023-11-01', 50, 5);

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Compliance' WHERE project_id = 3;

ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN actual_hours TYPE NUMERIC(8, 2);
ALTER TABLE project_tasks ALTER COLUMN estimated_hours TYPE NUMERIC(8, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Backend Dev');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Frontend Dev');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Security Analyst');

UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE departments SET budget = budget + 10000 WHERE name = 'HR';

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;

UPDATE projects SET progress_percentage = 80 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 20 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 3;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (1, 'Final Review', 1, '2023-12-20', 5, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (2, 'User Registration', 4, '2023-09-15', 25, 3);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);

UPDATE projects SET cost_center_code = 'CC-101' WHERE project_id = 1;
UPDATE projects SET cost_center_code = 'CC-102' WHERE project_id = 2;
UPDATE projects SET cost_center_code = 'CC-103' WHERE project_id = 3;

INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Project Sponsor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 2, 'Technical Lead');

UPDATE project_tasks SET actual_hours = 18 WHERE task_id = 1;
UPDATE project_tasks SET actual_hours = 35 WHERE task_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 2;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);

UPDATE employees SET emergency_contact = 'Jane Doe' WHERE employee_id = 1;
UPDATE employees SET emergency_contact = 'John Smith' WHERE employee_id = 2;
UPDATE employees SET emergency_contact = 'Mark Brown' WHERE employee_id = 3;
UPDATE employees SET emergency_contact = 'Sarah Davis' WHERE employee_id = 4;
UPDATE employees SET emergency_contact = 'Mike Evans' WHERE employee_id = 5;

ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (2, 'Auth Middleware', 3, '2023-10-10', 15, 4);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (3, 'Firewall Setup', 5, '2023-12-05', 20, 5);

UPDATE projects SET progress_percentage = 90 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 40 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 30 WHERE project_id = 3;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
UPDATE employees SET employment_type = 'Full-Time';

ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET confidential = TRUE WHERE project_name = 'Security Audit';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 6, 'Junior Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 7, 'Intern');

UPDATE projects SET progress_percentage = 100 WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;

ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER REFERENCES employees(employee_id);
UPDATE project_tasks SET approved_by = 1 WHERE project_id = 1;

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (2, 'API Endpoint V1', 4, '2023-11-01', 20, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours, priority_score) VALUES (3, 'SSL Config', 5, '2023-12-20', 10, 5)