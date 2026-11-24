DROP VIEW IF EXISTS v_employee_project_summary;
DROP VIEW IF EXISTS v_department_stats;

ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS departments_manager_id_fkey;
ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_departments_manager;
ALTER TABLE IF EXISTS employees DROP CONSTRAINT IF EXISTS employees_department_id_fkey;

DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS readonly_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    cost_center VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    estimated_budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    role VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(15, 2) NOT NULL,
    bonus NUMERIC(15, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE VIEW v_department_stats AS
SELECT 
    d.department_id,
    d.department_name,
    d.budget AS total_budget,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    COALESCE(SUM(s.base_salary), 0) AS total_base_salaries,
    COALESCE(AVG(s.base_salary), 0) AS average_base_salary,
    COALESCE(SUM(s.bonus), 0) AS total_bonuses,
    (d.budget - COALESCE(SUM(s.base_salary), 0) - COALESCE(SUM(s.bonus), 0)) AS remaining_budget
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id AND e.is_active = TRUE
LEFT JOIN salaries s ON e.employee_id = s.employee_id AND s.is_current = TRUE
GROUP BY d.department_id, d.department_name, d.budget;

CREATE OR REPLACE VIEW v_employee_project_summary AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee_name,
    e.job_title,
    d.department_name,
    COUNT(ep.project_id) AS total_projects,
    STRING_AGG(p.project_name || ' (' || ep.role || ')', ', ' ORDER BY p.project_name) AS projects_list,
    SUM(ep.allocated_hours_per_week) AS total_allocated_hours,
    CASE 
        WHEN SUM(ep.allocated_hours_per_week) > 40.00 THEN 'OVERALLOCATED'
        WHEN SUM(ep.allocated_hours_per_week) = 40.00 THEN 'FULLY_ALLOCATED'
        ELSE 'UNDERALLOCATED'
    END AS allocation_status
FROM employees e
JOIN departments d ON e.department_id = d.department_id
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
LEFT JOIN projects p ON ep.project_id = p.project_id
WHERE e.is_active = TRUE
GROUP BY e.employee_id, e.first_name, e.last_name, e.job_title, d.department_name;

INSERT INTO departments (department_name, cost_center, budget) VALUES 
('Engineering', 'CC-ENG-101', 1500000.00),
('Product Management', 'CC-PROD-202', 800000.00),
('Sales', 'CC-SALE-303', 1200000.00),
('Human Resources', 'CC-HR-404', 400000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, is_active, metadata) VALUES 
('John', 'Doe', 'john.doe@company.com', '+1-555-0101', '2020-01-15', 'VP of Engineering', 1, TRUE, '{"office": "A-101", "skills": ["Go", "Kubernetes", "PostgreSQL"]}'),
('Jane', 'Smith', 'jane.smith@company.com', '+1-555-0102', '2021-03-22', 'Senior Product Manager', 2, TRUE, '{"office": "B-202", "skills": ["Agile", "Scrum", "Roadmapping"]}'),
('Alice', 'Johnson', 'alice.johnson@company.com', '+1-555-0103', '2022-06-01', 'Software Engineer', 1, TRUE, '{"office": "A-104", "skills": ["Python", "Django", "React"]}'),
('Bob', 'Brown', 'bob.brown@company.com', '+1-555-0104', '2019-11-10', 'HR Director', 4, TRUE, '{"office": "C-301", "skills": ["Recruiting", "Employee Relations"]}');

UPDATE departments SET manager_id = 1 WHERE department_name = 'Engineering';
UPDATE departments SET manager_id = 2 WHERE department_name = 'Product Management';
UPDATE departments SET manager_id = 4 WHERE department_name = 'Human Resources';

INSERT INTO projects (project_name, description, start_date, end_date, status, estimated_budget) VALUES 
('Cloud Migration', 'Migrate on-premise infrastructure to AWS', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 500000.00),
('Product Redesign', 'Revamp UI/UX of the main product', '2023-06-01', '2024-03-31', 'IN_PROGRESS', 300000.00),
('HR Portal', 'Build internal employee portal', '2024-01-15', NULL, 'PLANNING', 80000.00);

INSERT INTO employee_projects (employee_id, project_id, role, allocated_hours_per_week) VALUES 
(1, 1, 'Technical Advisor', 10.00),
(3, 1, 'Lead Engineer', 30.00),
(3, 2, 'Full Stack Developer', 10.00),
(2, 2, 'Product Owner', 25.00),
(4, 3, 'Project Sponsor', 5.00);

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, is_current) VALUES 
(1, 160000.00, 20000.00, '2023-01-01', TRUE),
(2, 120000.00, 15000.00, '2023-01-01', TRUE),
(3, 105000.00, 5000.00, '2023-01-01', TRUE),
(4, 110000.00, 10000.00, '2023-01-01', TRUE);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO app_developer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_developer;
GRANT SELECT ON v_department_stats TO app_developer;
GRANT SELECT ON v_employee_project_summary TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON TABLE employees TO readonly_user;
GRANT SELECT ON TABLE departments TO readonly_user;
GRANT SELECT ON TABLE projects TO readonly_user;
GRANT SELECT ON TABLE employee_projects TO readonly_user;
GRANT SELECT ON TABLE salaries TO readonly_user;
GRANT SELECT ON TABLE audit_logs TO readonly_user;
GRANT SELECT ON v_department_stats TO readonly_user;
GRANT SELECT ON v_employee_project_summary TO readonly_user;