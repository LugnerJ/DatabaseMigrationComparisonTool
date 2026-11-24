DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;

ALTER TABLE IF EXISTS employees DROP CONSTRAINT IF EXISTS fk_employee_department;
ALTER TABLE IF EXISTS employees DROP CONSTRAINT IF EXISTS fk_employee_manager;

DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(15, 2) NOT NULL CHECK (salary > 0),
    commission_pct NUMERIC(4, 2) DEFAULT 0.00 CHECK (commission_pct >= 0 AND commission_pct <= 1.00),
    manager_id INT,
    department_id INT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    manager_id INT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    location_street VARCHAR(255),
    location_city VARCHAR(100),
    location_state VARCHAR(100),
    location_country VARCHAR(100),
    postal_code VARCHAR(20),
    budget NUMERIC(20, 2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE RESTRICT;
ALTER TABLE employees ADD CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE RESTRICT;

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'Planning' CHECK (status IN ('Planning', 'Active', 'Suspended', 'Completed', 'Cancelled')),
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
    department_id INT NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    project_lead_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    role VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100.00),
    joined_date DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    task_title VARCHAR(200) NOT NULL,
    task_description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'Medium' CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    status VARCHAR(50) NOT NULL DEFAULT 'To Do' CHECK (status IN ('To Do', 'In Progress', 'Under Review', 'Done', 'Blocked')),
    estimated_hours NUMERIC(6, 2) NOT NULL CHECK (estimated_hours >= 0),
    actual_hours NUMERIC(6, 2) DEFAULT 0.00 CHECK (actual_hours >= 0),
    assigned_to INT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_username VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INT,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45)
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    review_date DATE NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    strengths TEXT,
    areas_for_improvement TEXT,
    development_plan TEXT,
    is_finalized BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, commission_pct, manager_id, department_id, is_active) VALUES
('Alice', 'Smith', 'alice.smith@company.com', '123-456-7890', '2020-01-15', 'CEO', 250000.00, 0.10, NULL, NULL, TRUE),
('Bob', 'Johnson', 'bob.johnson@company.com', '123-456-7891', '2020-02-01', 'VP of Engineering', 180000.00, 0.05, NULL, NULL, TRUE),
('Charlie', 'Brown', 'charlie.brown@company.com', '123-456-7892', '2020-03-01', 'Engineering Manager', 140000.00, 0.00, NULL, NULL, TRUE),
('Diana', 'Prince', 'diana.prince@company.com', '123-456-7893', '2021-06-01', 'Senior Software Engineer', 120000.00, 0.00, NULL, NULL, TRUE),
('Evan', 'Wright', 'evan.wright@company.com', '123-456-7894', '2022-01-10', 'Junior Software Engineer', 80000.00, 0.00, NULL, NULL, TRUE),
('Fiona', 'Gallagher', 'fiona.gallagher@company.com', '123-456-7895', '2020-02-15', 'VP of HR', 150000.00, 0.05, NULL, NULL, TRUE),
('George', 'Costanza', 'george.costanza@company.com', '123-456-7896', '2021-05-12', 'HR Specialist', 70000.00, 0.00, NULL, NULL, TRUE),
('Harriet', 'Tubman', 'harriet.tubman@company.com', '123-456-7897', '2019-11-01', 'VP of Finance', 170000.00, 0.08, NULL, NULL, TRUE),
('Ian', 'Malcolm', 'ian.malcolm@company.com', '123-456-7898', '2021-08-20', 'Financial Analyst', 95000.00, 0.00, NULL, NULL, TRUE),
('Julia', 'Roberts', 'julia.roberts@company.com', '123-456-7899', '2022-03-15', 'Marketing Director', 130000.00, 0.12, NULL, NULL, TRUE);

INSERT INTO departments (department_name, manager_id, location_street, location_city, location_state, location_country, postal_code, budget) VALUES
('Executive', NULL, '100 Corporate Parkway', 'New York', 'NY', 'USA', '10001', 1000000.00),
('Engineering', NULL, '101 Tech Way', 'San Francisco', 'CA', 'USA', '94105', 5000000.00),
('Human Resources', NULL, '100 Corporate Parkway', 'New York', 'NY', 'USA', '10001', 500000.00),
('Finance', NULL, '100 Corporate Parkway', 'New York', 'NY', 'USA', '10001', 1200000.00),
('Marketing', NULL, '202 Creative Ave', 'Los Angeles', 'CA', 'USA', '90028', 800000.00);

UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Executive') WHERE email = 'alice.smith@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Engineering'), manager_id = (SELECT employee_id FROM employees WHERE email = 'alice.smith@company.com') WHERE email = 'bob.johnson@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Engineering'), manager_id = (SELECT employee_id FROM employees WHERE email = 'bob.johnson@company.com') WHERE email = 'charlie.brown@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Engineering'), manager_id = (SELECT employee_id FROM employees WHERE email = 'charlie.brown@company.com') WHERE email = 'diana.prince@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Engineering'), manager_id = (SELECT employee_id FROM employees WHERE email = 'charlie.brown@company.com') WHERE email = 'evan.wright@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Human Resources'), manager_id = (SELECT employee_id FROM employees WHERE email = 'alice.smith@company.com') WHERE email = 'fiona.gallagher@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Human Resources'), manager_id = (SELECT employee_id FROM employees WHERE email = 'fiona.gallagher@company.com') WHERE email = 'george.costanza@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Finance'), manager_id = (SELECT employee_id FROM employees WHERE email = 'alice.smith@company.com') WHERE email = 'harriet.tubman@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Finance'), manager_id = (SELECT employee_id FROM employees WHERE email = 'harriet.tubman@company.com') WHERE email = 'ian.malcolm@company.com';
UPDATE employees SET department_id = (SELECT department_id FROM departments WHERE department_name = 'Marketing'), manager_id = (SELECT employee_id FROM employees WHERE email = 'alice.smith@company.com') WHERE email = 'julia.roberts@company.com';

UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'alice.smith@company.com') WHERE department_name = 'Executive';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'bob.johnson@company.com') WHERE department_name = 'Engineering';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'fiona.gallagher@company.com') WHERE department_name = 'Human Resources';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'harriet.tubman@company.com') WHERE department_name = 'Finance';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'julia.roberts@company.com') WHERE department_name = 'Marketing';

INSERT INTO projects (project_name, description, start_date, end_date, status, budget, department_id, project_lead_id) VALUES
('Apollo Initiative', 'Migration of our core systems to cloud-native microservices architecture', '2023-01-01', '2024-06-30', 'Active', 1200000.00, (SELECT department_id FROM departments WHERE department_name = 'Engineering'), (SELECT employee_id FROM employees WHERE email = 'charlie.brown@company.com')),
('Project Phoenix', 'Rebranding campaign and customer outreach program', '2023-05-01', '2023-12-31', 'Completed', 350000.00, (SELECT department_id FROM departments WHERE department_name = 'Marketing'), (SELECT employee_id FROM employees WHERE email = 'julia.roberts@company.com')),
('Talent Acquisition 2024', 'Global hiring campaign to support engineering scale up', '2023-09-01', '2024-12-31', 'Active', 150000.00, (SELECT department_id FROM departments WHERE department_name = 'Human Resources'), (SELECT employee_id FROM employees WHERE email = 'george.costanza@company.com')),
('Audit & Compliance Ready', 'Financial optimization and preparation for the annual internal audit', '2023-10-15', NULL, 'Active', 90000.00, (SELECT department_id FROM departments WHERE department_name = 'Finance'), (SELECT employee_id FROM employees WHERE email = 'ian.malcolm@company.com'));

INSERT INTO project_members (project_id, employee_id, role, allocation_percentage, joined_date) VALUES
((SELECT project_id FROM projects WHERE project_name = 'Apollo Initiative'), (SELECT employee_id FROM employees WHERE email = 'charlie.brown@company.com'), 'Project Manager', 50.00, '2023-01-01'),
((SELECT project_id FROM projects WHERE project_name = 'Apollo Initiative'), (SELECT employee_id FROM employees WHERE email = 'diana.prince@company.com'), 'Lead Architect', 100.00, '2023-01-01'),
((SELECT project_id FROM projects WHERE project_name = 'Apollo Initiative'), (SELECT employee_id FROM employees WHERE email = 'evan.wright@company.com'), 'Software Developer', 100.00, '2023-02-01'),
((SELECT project_id FROM projects WHERE project_name = 'Project Phoenix'), (SELECT employee_id FROM employees WHERE email = 'julia.roberts@company.com'), 'Campaign Director', 40.00, '2023-05-01'),
((SELECT project_id FROM projects WHERE project_name = 'Talent Acquisition 2024'), (SELECT employee_id FROM employees WHERE email = 'george.costanza@company.com'), 'Recruitment Lead', 80.00, '2023-09-01'),
((SELECT project_id FROM projects WHERE project_name = 'Audit & Compliance Ready'), (SELECT employee_id FROM employees WHERE email = 'ian.malcolm@company.com'), 'Lead Auditor', 100.00, '2023-10-15');

INSERT INTO project_tasks (project_id, task_title, task_description, priority, status, estimated_hours, actual_hours, assigned_to, due_date) VALUES
((SELECT project_id FROM projects WHERE project_name = 'Apollo Initiative'), 'Database Schema Design', 'Design highly normalized relational database schema with PostgreSQL 16 features.', 'High', 'Done', 40.00, 42.50, (SELECT employee_id FROM employees WHERE email = 'diana.prince@company.com'), '2023-01-15'),
((SELECT project_id FROM projects WHERE project_name = 'Apollo Initiative'), 'Setup CI/CD Pipelines', 'Configure automated testing and container deployment pipelines.', 'Medium', 'Done', 30.00, 28.00, (SELECT employee_id FROM employees WHERE email = 'evan.wright@company.com'), '2023-02-15'),
((SELECT project_id FROM projects WHERE project_name = 'Apollo Initiative'), 'Implement Auth Service', 'Migrate user credentials and session management to OAuth2 provider.', 'Critical', 'In Progress', 80.00, 45.00, (SELECT employee_id FROM employees WHERE email = 'diana.prince@company.com'), '2023-12-15'),
((SELECT project_id FROM projects WHERE project_name = 'Project Phoenix'), 'Final Brand Guidelines Draft', 'Approve fonts, colors, and assets for release.', 'High', 'Done', 20.00, 22.00, (SELECT employee_id FROM employees WHERE email = 'julia.roberts@company.com'), '2023-06-01'),
((SELECT project_id FROM projects WHERE project_name = 'Talent Acquisition 2024'), 'Sourcing Technical Candidates', 'Review resume profiles on engineering networks and tech hubs.', 'Medium', 'In Progress', 120.00, 95.00, (SELECT employee_id FROM employees WHERE email = 'george.costanza@company.com'), '2024-03-31'),
((SELECT project_id FROM projects WHERE project_name = 'Audit & Compliance Ready'), 'Internal Ledger Consistency Check', 'Reconcile ledger with bank transaction records from Q1-Q3.', 'High', 'Under Review', 60.00, 58.00, (SELECT employee_id FROM employees WHERE email = 'ian.malcolm@company.com'), '2023-11-30');

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, strengths, areas_for_improvement, development_plan, is_finalized) VALUES
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@company.com'), (SELECT employee_id FROM employees WHERE email = 'bob.johnson@company.com'), '2023-11-15', 4, 'Excellent project execution during Apollo Initiative phase 1.', 'Could improve cross-department collaboration speed.', 'Enroll in executive collaboration workshop in Q1.', TRUE),
((SELECT employee_id FROM employees WHERE email = 'diana.prince@company.com'), (SELECT employee_id FROM employees WHERE email = 'charlie.brown@company.com'), '2023-11-20', 5, 'Superb software architecture design. Extremely high standards.', 'None observed.', 'Promote to Principal Architect track.', TRUE);

INSERT INTO audit_logs (actor_username, action_performed, target_table, record_id, old_values, new_values, ip_address) VALUES
('migration_runner', 'TABLE_CREATION', 'employees', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1'),
('migration_runner', 'TABLE_CREATION', 'departments', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1'),
('migration_runner', 'TABLE_CREATION', 'projects', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1'),
('migration_runner', 'TABLE_CREATION', 'project_members', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1'),
('migration_runner', 'TABLE_CREATION', 'project_tasks', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1'),
('migration_runner', 'TABLE_CREATION', 'performance_reviews', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1'),
('migration_runner', 'TABLE_CREATION', 'audit_logs', NULL, NULL, '{"status": "success", "engine": "PostgreSQL 16"}', '127.0.0.1');

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

SELECT 
    d.department_name,
    e.first_name || ' ' || e.last_name AS manager_name,
    p.project_name,
    p.budget AS project_budget,
    COUNT(pt.task_id) AS total_tasks,
    SUM(pt.estimated_hours) AS total_estimated_hours,
    SUM(pt.actual_hours) AS total_actual_hours,
    COALESCE(SUM(pt.actual_hours) - SUM(pt.estimated_hours), 0) AS variance_hours,
    AVG(pr.rating) AS avg_performance_rating
FROM departments d
LEFT JOIN employees e ON d.manager_id = e.employee_id
LEFT JOIN projects p ON d.department_id = p.department_id
LEFT JOIN project_tasks pt ON p.project_id = pt.project_id
LEFT JOIN employees team ON pt.assigned_to = team.employee_id
LEFT JOIN performance_reviews pr ON team.employee_id = pr.employee_id
GROUP BY d.department_name, e.first_name, e.last_name, p.project_name, p.budget
ORDER BY d.department_name ASC, p.budget DESC;