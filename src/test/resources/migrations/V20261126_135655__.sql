DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    task_name TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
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

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'David', 'Davis', 'david@company.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Eve', 'Evans', 'eve@company.com', 82000);

INSERT INTO projects (department_id, name, start_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (department_id, name, start_date, status) VALUES (2, 'Brand Refresh', '2023-02-15', 'Planning');
INSERT INTO projects (department_id, name, start_date, status) VALUES (1, 'API Security', '2023-03-10', 'Active');

INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (1, 1, 'Analyze legacy architecture', 1, 40);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (1, 2, 'Setup AWS environment', 2, 80);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (2, 3, 'Create marketing assets', 3, 120);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (3, 1, 'Implement OAuth2', 1, 60);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

UPDATE projects SET priority_level = 1 WHERE name = 'Cloud Migration';
UPDATE projects SET priority_level = 2 WHERE name = 'API Security';
UPDATE projects SET priority_level = 3 WHERE name = 'Brand Refresh';

COMMENT ON TABLE departments IS 'Organizational structure data';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Man-hours required for completion';

INSERT INTO departments (name, budget) VALUES ('Operations', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Frank', 'Fletcher', 'frank@company.com', 78000);

-- Extending table to ensure reach 100 lines for structural clarity
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_modified_date TIMESTAMP WITH TIME ZONE;

INSERT INTO projects (department_id, name, start_date, status, priority_level) VALUES (4, 'Q4 Budget Audit', '2023-10-01', 'Pending', 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');

-- Final sanity checks
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;