DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_spent NUMERIC(5, 2),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 95000);
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Migration Alpha', 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Schema Design', 20);
INSERT INTO task_logs (task_id, employee_id, hours_spent, notes) VALUES (1, 1, 4.5, 'Started drafting schema');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_proj_status ON projects(status_code);
CREATE INDEX idx_log_task ON task_logs(task_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_log_emp ON task_logs(employee_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_logs ALTER COLUMN log_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE tasks ALTER COLUMN category_tag TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN client_name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN office_location TYPE VARCHAR(500);
ALTER TABLE task_logs ALTER COLUMN notes TYPE TEXT;
ALTER TABLE projects ALTER COLUMN status_code TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN address TYPE TEXT;
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(255);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(300);

-- Finalizing infrastructure requirements
COMMENT ON TABLE employees IS 'Table storing all corporate employee data';
COMMENT ON TABLE projects IS 'Table tracking current and past project lifecycles';
COMMENT ON TABLE tasks IS 'Granular task tracking for internal projects';
COMMENT ON TABLE task_logs IS 'Audit trail for hourly contributions per task';
COMMENT ON TABLE departments IS 'Organizational structure and budget mapping';
COMMENT ON TABLE project_assignments IS 'Mapping of staff to specific project roles';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.version_number IS 'Incremental version for migration tracking';
COMMENT ON COLUMN tasks.estimated_hours IS 'Projected man-hours for completion';
COMMENT ON COLUMN departments.budget IS 'Annual department allocation';