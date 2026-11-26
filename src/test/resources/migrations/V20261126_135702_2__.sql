DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES company_departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_to FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_mem_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_mem_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;

GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT ON projects TO junior_user;
GRANT SELECT ON project_tasks TO junior_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO company_departments (department_name, location_code, manager_id, budget_limit) VALUES ('Engineering', 'NYC-01', 1, 500000.00);
INSERT INTO projects (project_name, department_id, start_date, status, priority) VALUES ('Cloud Migration', 1, '2023-01-01', 'In Progress', 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Database Schema Setup', 1, 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Load Testing', 2, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Documentation', 1, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, completion_percentage) VALUES (1, 'Security Review', 2, 0);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN external_contractor BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE employees IS 'Standard employee data repository';
COMMENT ON TABLE company_departments IS 'Company organizational hierarchy structure';
COMMENT ON TABLE projects IS 'Active and historical project tracking';
COMMENT ON TABLE project_tasks IS 'Granular task management for projects';
COMMENT ON TABLE project_members IS 'Mapping table for staff assignments';

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_mem_proj ON project_members(project_id);
CREATE INDEX idx_mem_emp ON project_members(employee_id);
CREATE INDEX idx_dept_manager ON company_departments(manager_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_employees_name ON employees(last_name, first_name);