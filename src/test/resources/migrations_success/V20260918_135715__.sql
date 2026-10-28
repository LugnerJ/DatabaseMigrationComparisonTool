DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assignment_start_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;
GRANT INSERT ON task_comments TO junior_dev;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2023-01-10');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', '2023-02-15');
INSERT INTO projects (department_id, title, start_date, budget_allocated) VALUES (1, 'Cloud Migration', '2024-01-01', 100000.00);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Infrastructure Setup', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Database Migration', 80);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Started working on the setup.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Still reviewing schemas.');
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_start_date) VALUES (1, 1, 'Lead Architect', '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_start_date) VALUES (2, 1, 'DBA', '2024-01-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);

-- Dummy updates to simulate complex migration logic
UPDATE projects SET is_completed = TRUE WHERE id = 1;
UPDATE project_tasks SET difficulty_rating = 5 WHERE estimated_hours > 50;
UPDATE project_tasks SET priority_label = 'High' WHERE difficulty_rating > 3;
UPDATE employees SET salary_level = 10 WHERE hire_date < '2023-06-01';

-- Final verification inserts
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Completed phase 1');
INSERT INTO projects (department_id, title, start_date, budget_allocated) VALUES (2, 'Brand Campaign', '2024-06-01', 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Market Research', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Design Assets', 60);

-- Ensure table constraints are valid
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_completed SET DEFAULT FALSE;

-- End of migration script