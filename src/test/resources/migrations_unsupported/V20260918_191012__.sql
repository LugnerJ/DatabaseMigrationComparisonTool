DROP TABLE IF EXISTS employee_audit CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS project_task CASCADE;
DROP TABLE IF EXISTS project CASCADE;
DROP TABLE IF EXISTS department CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_task (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project(project_id),
    employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date DATE NOT NULL,
    completion_date DATE,
    status VARCHAR(50) DEFAULT 'pending',
    priority VARCHAR(20) DEFAULT 'medium',
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2)
);

CREATE TABLE department_budget (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES department(department_id),
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
    approval_status VARCHAR(50) DEFAULT 'pending',
    approved_by VARCHAR(255),
    approval_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(department_id, fiscal_year)
);

CREATE TABLE employee_audit (
    audit_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee(employee_id),
    audit_action VARCHAR(50) NOT NULL,
    previous_salary NUMERIC(12, 2),
    new_salary NUMERIC(12, 2),
    previous_department_id INTEGER,
    new_department_id INTEGER,
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    audited_by VARCHAR(255) NOT NULL,
    audit_notes TEXT
);

CREATE INDEX idx_employee_department ON employee(department_id);
CREATE INDEX idx_employee_email ON employee(email);
CREATE INDEX idx_project_department ON project(department_id);
CREATE INDEX idx_project_status ON project(status);
CREATE INDEX idx_task_project ON project_task(project_id);
CREATE INDEX idx_task_employee ON project_task(employee_id);
CREATE INDEX idx_task_status ON project_task(status);
CREATE INDEX idx_budget_department_year ON department_budget(department_id, fiscal_year);
CREATE INDEX idx_audit_employee ON employee_audit(employee_id);
CREATE INDEX idx_audit_timestamp ON employee_audit(audit_timestamp);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO audit_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON department TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_task TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budget TO app_user;

GRANT USAGE, SELECT ON SEQUENCE department_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employee_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_project_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_task_task_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE department_budget_budget_id_seq TO app_user;

GRANT SELECT ON employee_audit TO audit_user;
GRANT INSERT ON employee_audit TO audit_user;
GRANT USAGE, SELECT ON SEQUENCE employee_audit_audit_id_seq TO audit_user;

GRANT SELECT ON department TO readonly_user;
GRANT SELECT ON employee TO readonly_user;
GRANT SELECT ON project TO readonly_user;
GRANT SELECT ON project_task TO readonly_user;
GRANT SELECT ON department_budget TO readonly_user;
GRANT SELECT ON employee_audit TO readonly_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_user;

REVOKE ALL PRIVILEGES ON employee_audit FROM app_user;

INSERT INTO department (department_name, location) VALUES ('Engineering', 'San Francisco');
INSERT INTO department (department_name, location) VALUES ('Marketing', 'New York');
INSERT INTO department (department_name, location) VALUES ('Human Resources', 'Boston');

INSERT INTO employee (employee_name, email, department_id, salary, hire_date) VALUES ('John Doe', 'john.doe@company.com', 1, 95000.00, '2020-01-15');
INSERT INTO employee (employee_name, email, department_id, salary, hire_date) VALUES ('Jane Smith', 'jane.smith@company.com', 2, 85000.00, '2021-03-22');
INSERT INTO employee (employee_name, email, department_id, salary, hire_date) VALUES ('Robert Johnson', 'robert.johnson@company.com', 1, 92000.00, '2019-07-10');

INSERT INTO project (project_name, project_description, department_id, start_date, budget, status) VALUES ('Mobile App Development', 'Develop cross-platform mobile application', 1, '2024-01-01', 250000.00, 'in-progress');
INSERT INTO project (project_name, project_description, department_id, start_date, budget, status) VALUES ('Brand Refresh Campaign', 'Complete brand identity overhaul and marketing campaign', 2, '2024-02-01', 150000.00, 'planning');

INSERT INTO project_task (project_id, employee_id, task_name, task_description, due_date, status, priority, estimated_hours) VALUES (1, 1, 'Backend API Development', 'Create REST API endpoints for mobile application', '2024-06-30', 'in-progress', 'high', 120.00);
INSERT INTO project_task (project_id, employee_id, task_name, task_description, due_date, status, priority, estimated_hours) VALUES (1, 3, 'Frontend UI Implementation', 'Design and implement user interface components', '2024-07-15', 'pending', 'high', 140.00);
INSERT INTO project_task (project_id, employee_id, task_name, task_description, due_date, status, priority, estimated_hours) VALUES (2, 2, 'Market Research Analysis', 'Conduct comprehensive market research and competitor analysis', '2024-05-30', 'pending', 'medium', 80.00);

INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, approval_status, approved_by, approval_date) VALUES (1, 2024, 500000.00, 250000.00, 'approved', 'CFO', '2024-01-10');
INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, approval_status, approved_by, approval_date) VALUES (2, 2024, 300000.00, 150000.00, 'approved', 'CFO', '2024-01-10');
INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, approval_status, approved_by, approval_date) VALUES (3, 2024, 200000.00, 0.00, 'pending', NULL, NULL);

INSERT INTO employee_audit (employee_id, audit_action, previous_salary, new_salary, new_department_id, new_status, audited_by, audit_notes) VALUES (1, 'hired', NULL, 95000.00, 1, 'active', 'system', 'Initial employee record creation');
INSERT INTO employee_audit (employee_id, audit_action, previous_salary, new_salary, new_department_id, new_status, audited_by, audit_notes) VALUES (2, 'hired', NULL, 85000.00, 2, 'active', 'system', 'Initial employee record creation');
INSERT INTO employee_audit (employee_id, audit_action, previous_salary, new_salary, new_department_id, new_status, audited_by, audit_notes) VALUES (3, 'hired', NULL, 92000.00, 1, 'active', 'system', 'Initial employee record creation');