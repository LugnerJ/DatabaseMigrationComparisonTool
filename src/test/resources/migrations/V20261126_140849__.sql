DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_metadata (
    metadata_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    config_key VARCHAR(100),
    config_value VARCHAR(500),
    last_updated TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, project_tasks TO employee_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks, task_comments TO employee_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_user TO manager_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, NOW());
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 1000000.00, NOW());
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 2000000.00, NOW());

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, TRUE);
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-06-10', 70000, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1);
INSERT INTO projects VALUES (2, 'HR Portal Update', '2023-06-01', '2023-12-31', 'Planning', 2);

INSERT INTO project_metadata VALUES (1, 1, 'AWS_REGION', 'us-east-1', NOW());
INSERT INTO project_metadata VALUES (2, 1, 'TIMEOUT_MS', '5000', NOW());
INSERT INTO project_metadata VALUES (3, 2, 'THEME_COLOR', 'BLUE', NOW());

INSERT INTO project_tasks VALUES (1, 1, 'Setup VPC', 'Configure network settings', 101, '2023-02-01 17:00:00');
INSERT INTO project_tasks VALUES (2, 1, 'Deploy DB', 'Migration of database schema', 102, '2023-03-01 17:00:00');
INSERT INTO project_tasks VALUES (3, 2, 'Design UI', 'Create mocks for portal', 103, '2023-07-01 17:00:00');

INSERT INTO task_comments VALUES (1, 1, 'Network ACLs need review', 101, NOW());
INSERT INTO task_comments VALUES (2, 1, 'DB migration script ready', 102, NOW());

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', NOW());
INSERT INTO project_assignments VALUES (2, 1, 102, 'Database Admin', NOW());
INSERT INTO project_assignments VALUES (3, 2, 103, 'UX Designer', NOW());

ALTER TABLE projects ADD COLUMN urgency_score INTEGER;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE projects SET urgency_score = 10 WHERE project_id = 1;
UPDATE projects SET urgency_score = 5 WHERE project_id = 2;
UPDATE employees SET seniority_level = 'Senior' WHERE emp_id = 101;
UPDATE employees SET seniority_level = 'Lead' WHERE emp_id = 102;
UPDATE employees SET seniority_level = 'Junior' WHERE emp_id = 103;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 2;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 3;

COMMENT ON TABLE projects IS 'Stores organization wide projects';
COMMENT ON COLUMN projects.project_name IS 'Official name of the project';
COMMENT ON COLUMN employees.salary IS 'Annual base salary';

CREATE TABLE audit_log (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_at TIMESTAMP
);

INSERT INTO audit_log VALUES (1, 'projects', 'INSERT', NOW());
INSERT INTO audit_log VALUES (2, 'employees', 'INSERT', NOW());
INSERT INTO audit_log VALUES (3, 'tasks', 'INSERT', NOW());

CREATE TABLE system_config (
    config_id INTEGER PRIMARY KEY,
    param_name VARCHAR(255),
    param_value VARCHAR(255)
);

INSERT INTO system_config VALUES (1, 'MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_config VALUES (2, 'VERSION', '1.0.0');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 3;

CREATE TABLE project_budgets (
    budget_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2)
);

INSERT INTO project_budgets VALUES (1, 1, 100000.00, 25000.00);
INSERT INTO project_budgets VALUES (2, 2, 50000.00, 5000.00);

ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id IN (1, 2, 3);

CREATE TABLE office_supplies (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(255),
    quantity INTEGER
);

INSERT INTO office_supplies VALUES (1, 'Monitor', 50);
INSERT INTO office_supplies VALUES (2, 'Keyboard', 50);
INSERT INTO office_supplies VALUES (3, 'Mouse', 50);

ALTER TABLE employees ADD COLUMN phone_extension INTEGER;
UPDATE employees SET phone_extension = 1001 WHERE emp_id = 101;
UPDATE employees SET phone_extension = 1002 WHERE emp_id = 102;
UPDATE employees SET phone_extension = 1003 WHERE emp_id = 103;

CREATE TABLE emergency_contacts (
    contact_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(emp_id),
    full_name VARCHAR(255),
    phone_number VARCHAR(20)
);

INSERT INTO emergency_contacts VALUES (1, 101, 'Jane Doe', '555-0101');
INSERT INTO emergency_contacts VALUES (2, 102, 'Bob Smith', '555-0102');
INSERT INTO emergency_contacts VALUES (3, 103, 'Tom Brown', '555-0103');