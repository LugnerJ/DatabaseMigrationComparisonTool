DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE db_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(5)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_level INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status_code VARCHAR(10),
    documentation_link TEXT,
    is_public BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    deadline DATE,
    completed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    assignment_date DATE,
    is_lead BOOLEAN
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', TRUE, 'ENG01');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, '2020-06-15', TRUE, 'MKT01');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2021-02-01', 1, 5, 'Senior Engineer', '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 1, 4, 'Lead Dev', '555-0102');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 'ACTIVE', 'http://wiki.corp/cm', TRUE);
INSERT INTO project_tasks VALUES (5001, 1, 'Architecture Review', 40.00, 35.50, '2023-03-01', '2023-02-28 17:00:00');
INSERT INTO project_assignments VALUES (1001, 1, 102, 'Full Stack Dev', '2023-01-10', TRUE);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(75);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_assigned TYPE VARCHAR(75);

COMMENT ON TABLE departments IS 'Stores organizational unit data';
COMMENT ON TABLE employees IS 'Contains personal and professional employee info';
COMMENT ON TABLE projects IS 'Lists all company initiatives';
COMMENT ON TABLE project_tasks IS 'Tracks granular task progress';
COMMENT ON TABLE project_assignments IS 'Links employees to projects';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status_code);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_assign_date ON project_assignments(assignment_date);

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_assignments;