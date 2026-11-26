DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-01', 80000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2023-02-01', 95000, 'active');
INSERT INTO projects (title, description, start_date, priority, manager_id, status) VALUES ('Database Migration', 'Migrate to PG 16', '2024-01-01', 1, 2, 'in-progress');
INSERT INTO tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup Schema', '2024-01-10', 1, 40);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial setup started');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);

COMMENT ON TABLE departments IS 'Organizational divisions';
COMMENT ON TABLE employees IS 'Company staff members';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE tasks IS 'Specific work items within projects';

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'active' WHERE status = 'in-progress';
UPDATE tasks SET severity_level = 'high' WHERE estimated_hours > 20;

INSERT INTO task_comments (task_id, employee_id, comment_text, importance_score) VALUES (1, 2, 'Looks good', 5);

COMMIT;