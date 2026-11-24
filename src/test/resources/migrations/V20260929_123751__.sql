DROP VIEW IF EXISTS employee_public_info;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS positions;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS reporting_analyst;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS db_auditor;

CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    cost_center VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE positions (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE,
    min_salary NUMERIC(12, 2) NOT NULL,
    max_salary NUMERIC(12, 2) NOT NULL,
    is_management BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(50),
    hire_date DATE NOT NULL,
    department_id INT NOT NULL,
    position_id INT NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE CASCADE,
    CONSTRAINT fk_employee_position FOREIGN KEY (position_id) REFERENCES positions (id) ON DELETE CASCADE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE CASCADE
);

CREATE TABLE project_assignments (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    role VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) NOT NULL,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_assignment_employee FOREIGN KEY (employee_id) REFERENCES employees (id) ON DELETE CASCADE,
    CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_row_data TEXT,
    new_row_data TEXT
);

ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(150) DEFAULT 'Main Corporate Campus';

INSERT INTO departments (name, cost_center, description) VALUES 
('Engineering', 'CC-101', 'Software development and infrastructure division'),
('Human Resources', 'CC-202', 'Talent acquisition, employee welfare and relations'),
('Finance', 'CC-303', 'Financial planning, budgeting, and corporate accounting'),
('Marketing', 'CC-404', 'Product marketing, branding, and public relations'),
('Legal', 'CC-505', 'Corporate governance, compliance, and legal advisory services');

INSERT INTO positions (title, min_salary, max_salary, is_management) VALUES 
('Junior Software Engineer', 50000.00, 80000.00, FALSE),
('Senior Software Engineer', 90000.00, 150000.00, FALSE),
('Engineering Manager', 130000.00, 200000.00, TRUE),
('HR Specialist', 45000.00, 75000.00, FALSE),
('HR Director', 110000.00, 180000.00, TRUE),
('Financial Analyst', 60000.00, 95000.00, FALSE),
('Chief Financial Officer', 180000.00, 350000.00, TRUE),
('Marketing Coordinator', 40000.00, 65000.00, FALSE),
('Marketing Director', 100000.00, 160000.00, TRUE),
('General Counsel', 150000.00, 280000.00, TRUE);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, department_id, position_id, salary, status) VALUES 
('Alice', 'Smith', 'alice.smith@corporate.com', '555-0101', '2020-03-15', 1, 3, 145000.00, 'Active'),
('Bob', 'Jones', 'bob.jones@corporate.com', '555-0102', '2021-06-20', 1, 2, 115000.00, 'Active'),
('Charlie', 'Brown', 'charlie.brown@corporate.com', '555-0103', '2022-01-10', 1, 1, 72000.00, 'Active'),
('Diana', 'Prince', 'diana.prince@corporate.com', '555-0201', '2019-11-01', 2, 5, 135000.00, 'Active'),
('Evan', 'Wright', 'evan.wright@corporate.com', '555-0202', '2021-08-14', 2, 4, 62000.00, 'Active'),
('Fiona', 'Gallagher', 'fiona.gallagher@corporate.com', '555-0301', '2018-05-23', 3, 7, 210000.00, 'Active'),
('George', 'Costanza', 'george.costanza@corporate.com', '555-0302', '2022-04-01', 3, 6, 78000.00, 'Active'),
('Hannah', 'Abbott', 'hannah.abbott@corporate.com', '555-0401', '2020-09-12', 4, 9, 120000.00, 'Active'),
('Ian', 'Malcolm', 'ian.malcolm@corporate.com', '555-0402', '2023-02-18', 4, 8, 55000.00, 'Active'),
('Julia', 'Roberts', 'julia.roberts@corporate.com', '555-0501', '2017-01-30', 5, 10, 195000.00, 'Active');

INSERT INTO projects (name, description, budget, start_date, end_date, department_id, is_active) VALUES 
('Project Alpha', 'Development of the primary enterprise core service platform', 500000.00, '2023-01-01', '2024-06-30', 1, TRUE),
('Project Beta', 'Migration of legacy physical servers to a secure private cloud structure', 250000.00, '2023-05-15', '2023-12-31', 1, FALSE),
('Talent Pipeline 2024', 'Re-evaluation and modernization of recruitment processes globally', 80000.00, '2023-09-01', '2024-08-31', 2, TRUE),
('Audit Preparation', 'Internal compliance verification for upcoming regulatory inspection', 45000.00, '2023-10-01', '2023-11-30', 3, FALSE),
('Brand Re-Launch', 'Strategic multi-channel marketing push for the next-generation products', 350000.00, '2024-01-15', '2024-12-31', 4, TRUE);

INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES 
(1, 1, 'Technical Director', 20.00),
(2, 1, 'Lead Engineer', 40.00),
(3, 1, 'Developer', 40.00),
(2, 2, 'Cloud Architect', 20.00),
(4, 3, 'Program Sponsor', 10.00),
(5, 3, 'Lead Recruiter', 35.00),
(6, 4, 'Financial Overseer', 15.00),
(7, 4, 'Lead Auditor', 40.00),
(8, 5, 'Campaign Director', 25.00),
(9, 5, 'Social Media Lead', 40.00);

INSERT INTO audit_logs (table_name, action, old_row_data, new_row_data) VALUES 
('departments', 'INSERT', NULL, 'Engineering department initialized'),
('departments', 'INSERT', NULL, 'Human Resources department initialized'),
('departments', 'INSERT', NULL, 'Finance department initialized'),
('departments', 'INSERT', NULL, 'Marketing department initialized'),
('departments', 'INSERT', NULL, 'Legal department initialized');

CREATE VIEW employee_public_info AS 
SELECT 
    id, 
    first_name, 
    last_name, 
    email, 
    phone, 
    hire_date, 
    department_id, 
    position_id, 
    status 
FROM employees;

GRANT SELECT ON departments TO reporting_analyst;
GRANT SELECT ON positions TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;
GRANT SELECT ON employee_public_info TO reporting_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON positions TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_id_seq, departments_id_seq, positions_id_seq TO hr_manager;

GRANT SELECT ON departments TO db_auditor;
GRANT SELECT ON positions TO db_auditor;
GRANT SELECT ON employees TO db_auditor;
GRANT SELECT ON projects TO db_auditor;
GRANT SELECT ON project_assignments TO db_auditor;
GRANT SELECT ON audit_logs TO db_auditor;
GRANT INSERT ON audit_logs TO db_auditor;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_id_seq, positions_id_seq, employees_id_seq, projects_id_seq, audit_logs_id_seq TO db_auditor;