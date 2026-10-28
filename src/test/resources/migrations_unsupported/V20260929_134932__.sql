DROP VIEW IF EXISTS v_employee_details;
DROP VIEW IF EXISTS v_project_allocations;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS app_reporter;

CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporter WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_name VARCHAR(200) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    estimated_cost NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    dept_id UUID NOT NULL,
    manager_id UUID,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE CASCADE,
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE salaries (
    salary_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    employee_id UUID NOT NULL,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_salary_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE
);

CREATE TABLE employee_projects (
    employee_id UUID NOT NULL,
    project_id UUID NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week INTEGER DEFAULT 40,
    joined_at DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_junction_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_junction_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    old_state JSON,
    new_state JSON,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE departments IS 'Stores organizational departments and their allocated budgets';
COMMENT ON COLUMN departments.cost_center IS 'Financial cost center identifier for accounting purposes';
COMMENT ON TABLE employees IS 'Core employee records including contact and hierarchy relationships';
COMMENT ON TABLE salaries IS 'Historical and active compensation packages per employee';

CREATE VIEW v_employee_details AS
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.email,
    e.job_title,
    d.dept_name,
    d.cost_center,
    m.first_name AS manager_first_name,
    m.last_name AS manager_last_name,
    s.base_salary,
    s.bonus,
    (s.base_salary + COALESCE(s.bonus, 0)) AS total_compensation
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN employees m ON e.manager_id = m.employee_id
LEFT JOIN salaries s ON e.employee_id = s.employee_id AND s.is_current = TRUE;

CREATE VIEW v_project_allocations AS
SELECT 
    p.project_id,
    p.project_name,
    p.code AS project_code,
    COUNT(ep.employee_id) AS total_assigned_employees,
    SUM(ep.allocated_hours_per_week) AS total_weekly_hours,
    p.estimated_cost
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
WHERE p.is_active = TRUE
GROUP BY p.project_id, p.project_name, p.code, p.estimated_cost;

INSERT INTO departments (dept_id, dept_name, budget, cost_center) VALUES
('a1111111-1111-1111-1111-111111111111', 'Engineering', 1500000.00, 'ENG-001'),
('b2222222-2222-2222-2222-222222222222', 'Human Resources', 350000.00, 'HR-002'),
('c3333333-3333-3333-3333-333333333333', 'Finance', 500000.00, 'FIN-003');

INSERT INTO employees (employee_id, first_name, last_name, email, phone, hire_date, job_title, dept_id, manager_id) VALUES
('d4444444-4444-4444-4444-444444444444', 'Alice', 'Smith', 'alice.smith@company.com', '+15550101', '2020-01-15', 'VP Engineering', 'a1111111-1111-1111-1111-111111111111', NULL),
('e5555555-5555-5555-5555-555555555555', 'Bob', 'Jones', 'bob.jones@company.com', '+15550102', '2021-03-10', 'Senior Developer', 'a1111111-1111-1111-1111-111111111111', 'd4444444-4444-4444-4444-444444444444'),
('f6666666-6666-6666-6666-666666666666', 'Charlie', 'Brown', 'charlie.brown@company.com', '+15550103', '2022-06-01', 'HR Director', 'b2222222-2222-2222-2222-222222222222', NULL);

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, is_current) VALUES
('d4444444-4444-4444-4444-444444444444', 180000.00, 25000.00, '2023-01-01', TRUE),
('e5555555-5555-5555-5555-555555555555', 130000.00, 10000.00, '2023-01-01', TRUE),
('f6666666-6666-6666-6666-666666666666', 110000.00, 5000.00, '2023-01-01', TRUE);

INSERT INTO projects (project_id, project_name, code, start_date, end_date, is_active, estimated_cost) VALUES
('77777777-7777-7777-7777-777777777777', 'NextGen Platform', 'PROJ-NGP', '2023-02-01', '2024-12-31', TRUE, 750000.00),
('88888888-8888-8888-8888-888888888888', 'Office Relocation', 'PROJ-OFR', '2023-05-01', '2023-10-31', FALSE, 50000.00);

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week) VALUES
('d4444444-4444-4444-4444-444444444444', '77777777-7777-7777-7777-777777777777', 'Sponsor', 10),
('e5555555-5555-5555-5555-555555555555', '77777777-7777-7777-7777-777777777777', 'Lead Architect', 40);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON TABLE v_employee_details TO app_reporter;
GRANT SELECT ON TABLE v_project_allocations TO app_reporter;
GRANT SELECT ON TABLE departments TO app_reporter;
GRANT SELECT ON TABLE projects TO app_reporter;
GRANT SELECT ON TABLE employees TO app_reporter;

ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);

UPDATE projects SET target_audience = 'Enterprise Customers' WHERE code = 'PROJ-NGP';
UPDATE departments SET description = 'Core engineering, R&D and systems architecture divisions' WHERE dept_name = 'Engineering';