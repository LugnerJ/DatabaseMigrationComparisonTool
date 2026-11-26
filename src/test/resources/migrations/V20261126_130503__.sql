DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location_code TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title TEXT,
    performance_rating INTEGER,
    office_phone TEXT,
    emergency_contact TEXT,
    contract_type TEXT,
    is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_estimate NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    project_status TEXT,
    description TEXT,
    client_name TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    task_category TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    last_updated_by TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_name TEXT,
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role TEXT,
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO developer_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN visa_status TEXT;
ALTER TABLE employees ADD COLUMN benefit_plan_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN qa_owner TEXT;
ALTER TABLE tasks ADD COLUMN ticket_reference TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_type TEXT;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN compensation_adjustments NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN;

INSERT INTO departments VALUES (1, 'Engineering', 'BLDG-A', 5000000.00, CURRENT_TIMESTAMP, TRUE, 'ENG-001', 'Tech Tower');
INSERT INTO departments VALUES (2, 'Marketing', 'BLDG-B', 2000000.00, CURRENT_TIMESTAMP, TRUE, 'MKT-001', 'Creative Hub');
INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (101, 'Alice Smith', 'alice@company.com', '2020-01-15');
INSERT INTO employees (employee_id, full_name, email, hire_date) VALUES (102, 'Bob Jones', 'bob@company.com', '2021-03-22');
INSERT INTO projects (project_id, project_name, priority_level) VALUES (500, 'Cloud Migration', 1);
INSERT INTO tasks (task_id, project_id, task_description) VALUES (9001, 500, 'Configure load balancer');
INSERT INTO task_comments (task_id, author_name, comment_text) VALUES (9001, 'Alice Smith', 'Starting migration now');
INSERT INTO project_assignments (project_id, employee_id, assignment_role) VALUES (500, 101, 'Lead Architect');

CREATE VIEW active_projects AS SELECT project_name FROM projects WHERE project_status = 'In Progress';
CREATE VIEW department_stats AS SELECT department_name, count(*) as emp_count FROM employees JOIN departments ON employees.department_id = departments.department_id GROUP BY department_name;
CREATE VIEW high_priority_tasks AS SELECT * FROM tasks WHERE severity_level = 'Critical';
CREATE VIEW project_overviews AS SELECT p.project_name, e.full_name as lead_name FROM projects p LEFT JOIN employees e ON p.project_lead_id = e.employee_id;
CREATE VIEW employee_roster AS SELECT full_name, email, job_title FROM employees;
CREATE VIEW unassigned_employees AS SELECT full_name FROM employees WHERE employee_id NOT IN (SELECT employee_id FROM project_assignments);
CREATE VIEW recent_comments AS SELECT * FROM task_comments WHERE created_at > CURRENT_DATE - INTERVAL '7 days';
CREATE VIEW task_load AS SELECT assigned_employee_id, count(*) as num_tasks FROM tasks GROUP BY assigned_employee_id;
CREATE VIEW department_budgets AS SELECT department_name, budget_allocation FROM departments;
CREATE VIEW task_completion AS SELECT task_id, completion_percentage FROM tasks WHERE completion_percentage < 100;