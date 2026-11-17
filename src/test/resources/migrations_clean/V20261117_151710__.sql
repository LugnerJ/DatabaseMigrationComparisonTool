DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    performance_score INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE NOT NULL,
    status TEXT DEFAULT 'open',
    estimated_hours INTEGER DEFAULT 0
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
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05');

INSERT INTO projects (manager_id, title, description, start_date, status) VALUES (1, 'Cloud Migration', 'Migrate legacy servers to AWS', '2023-06-01', 'in-progress');
INSERT INTO projects (manager_id, title, description, start_date, status) VALUES (1, 'Data Warehouse', 'Build central data hub', '2023-09-01', 'planned');

INSERT INTO tasks (project_id, title, priority, due_date, estimated_hours) VALUES (1, 'Database Export', 1, '2023-12-01', 10);
INSERT INTO tasks (project_id, title, priority, due_date, estimated_hours) VALUES (1, 'Environment Setup', 2, '2023-12-15', 20);
INSERT INTO tasks (project_id, title, priority, due_date, estimated_hours) VALUES (2, 'Schema Design', 1, '2024-01-10', 40);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Starting the export process now.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Looks good, please proceed.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Backend Developer');

ALTER TABLE employees ADD COLUMN department_name_cache TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN assigned_to_employee INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN complexity_level TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE project_assignments ADD COLUMN leave_date DATE;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN platform_source TEXT;
ALTER TABLE project_assignments ADD COLUMN contractual_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead TEXT;
ALTER TABLE tasks ADD COLUMN category_tag TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN extension_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_code TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE tasks ADD COLUMN dependency_type TEXT;
ALTER TABLE task_comments ADD COLUMN user_ip_address TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_code TEXT;