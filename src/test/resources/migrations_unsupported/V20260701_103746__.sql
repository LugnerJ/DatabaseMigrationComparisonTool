CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    location TEXT
);
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department_id BIGINT NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    hired_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    CHECK (end_date IS NULL OR end_date >= start_date)
);
CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    description TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('pending','in_progress','completed','cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role TEXT NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    action TEXT NOT NULL,
    performed_by BIGINT,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    details JSON
);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_name_lower ON projects(lower(name));
CREATE ROLE hr_manager LOGIN PASSWORD 'hr_pass_123';
CREATE ROLE project_manager LOGIN PASSWORD 'pm_pass_123';
CREATE ROLE developer LOGIN PASSWORD 'dev_pass_123';
CREATE ROLE viewer LOGIN PASSWORD 'view_pass_123';
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT ON departments, employees, employee_projects, audit_logs TO viewer;
GRANT SELECT ON projects TO viewer;
GRANT SELECT ON tasks TO viewer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_department_id_seq TO hr_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_employee_id_seq TO hr_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO project_manager,developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE tasks_task_id_seq TO project_manager,developer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO project_manager,hr_manager;