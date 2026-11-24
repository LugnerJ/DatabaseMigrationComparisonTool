DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS salary_information;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_description TEXT,
    budget_allocation NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255),
    location_code VARCHAR(10),
    cost_center_id VARCHAR(50) UNIQUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    termination_date DATE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    job_title VARCHAR(150),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE,
    employee_number VARCHAR(50) UNIQUE NOT NULL,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(14, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PLANNING',
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(100) UNIQUE NOT NULL,
    priority_level INTEGER CHECK (priority_level >= 1 AND priority_level <= 5),
    estimated_hours NUMERIC(8, 2)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_on_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(6, 2),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(50) DEFAULT 'PENDING',
    priority_level INTEGER CHECK (priority_level >= 1 AND priority_level <= 5),
    due_date DATE,
    estimated_duration_hours NUMERIC(8, 2),
    actual_duration_hours NUMERIC(8, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    parent_task_id INTEGER REFERENCES tasks(task_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    overall_rating NUMERIC(3, 1) CHECK (overall_rating >= 1 AND overall_rating <= 5),
    technical_skills_rating NUMERIC(3, 1),
    communication_rating NUMERIC(3, 1),
    teamwork_rating NUMERIC(3, 1),
    leadership_rating NUMERIC(3, 1),
    review_comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_finalized BOOLEAN DEFAULT FALSE
);
CREATE TABLE salary_information (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL UNIQUE REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    annual_bonus_percentage NUMERIC(5, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    salary_grade VARCHAR(10),
    pay_frequency VARCHAR(20) DEFAULT 'MONTHLY',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_current BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    permission_type VARCHAR(50) NOT NULL,
    is_granted BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by_employee_id INTEGER REFERENCES employees(employee_id),
    UNIQUE(role_name, resource_name, permission_type)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    changed_by_employee_id INTEGER REFERENCES employees(employee_id),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(500)
);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_lead ON projects(lead_employee_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to_employee_id);
CREATE INDEX idx_tasks_status ON tasks(task_status);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_task_comments_employee ON task_comments(employee_id);
CREATE INDEX idx_reviews_employee ON performance_reviews(employee_id);
CREATE INDEX idx_reviews_reviewer ON performance_reviews(reviewer_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
INSERT INTO departments (department_name, department_description, budget_allocation, manager_email, location_code, cost_center_id) VALUES
('Human Resources', 'Department responsible for employee recruitment and management', 500000.00, 'hr.manager@company.com', 'LOC001', 'CC0001'),
('Information Technology', 'Department responsible for technology infrastructure and development', 1200000.00, 'it.manager@company.com', 'LOC002', 'CC0002'),
('Finance', 'Department responsible for financial planning and management', 800000.00, 'finance.manager@company.com', 'LOC001', 'CC0003'),
('Marketing', 'Department responsible for marketing campaigns and brand management', 600000.00, 'marketing.manager@company.com', 'LOC003', 'CC0004'),
('Operations', 'Department responsible for operational efficiency and management', 900000.00, 'ops.manager@company.com', 'LOC002', 'CC0005');
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, department_id, job_title, employment_status, employee_number, emergency_contact_name, emergency_contact_phone) VALUES
('John', 'Anderson', 'john.anderson@company.com', '555-0101', '2020-01-15', 1, 'HR Manager', 'ACTIVE', 'EMP001', 'Jane Anderson', '555-0100'),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0102', '2019-06-20', 2, 'Senior Software Engineer', 'ACTIVE', 'EMP002', 'Mike Johnson', '555-0103'),
('Michael', 'Williams', 'michael.williams@company.com', '555-0104', '2021-03-10', 2, 'DevOps Engineer', 'ACTIVE', 'EMP003', 'Patricia Williams', '555-0105'),
('Emily', 'Davis', 'emily.davis@company.com', '555-0106', '2020-09-05', 3, 'Financial Analyst', 'ACTIVE', 'EMP004', 'Robert Davis', '555-0107'),
('James', 'Miller', 'james.miller@company.com', '555-0108', '2022-01-18', 4, 'Marketing Specialist', 'ACTIVE', 'EMP005', 'Linda Miller', '555-0109'),
('Lisa', 'Wilson', 'lisa.wilson@company.com', '555-0110', '2020-11-22', 5, 'Operations Manager', 'ACTIVE', 'EMP006', 'David Wilson', '555-0111'),
('Christopher', 'Moore', 'christopher.moore@company.com', '555-0112', '2021-05-14', 1, 'Recruiter', 'ACTIVE', 'EMP007', 'Susan Moore', '555-0113'),
('Jessica', 'Taylor', 'jessica.taylor@company.com', '555-0114', '2019-08-30', 2, 'Backend Developer', 'ACTIVE', 'EMP008', 'Thomas Taylor', '555-0115');
INSERT INTO projects (project_name, project_description, start_date, end_date, budget_amount, status, lead_employee_id, department_id, project_code, priority_level, estimated_hours) VALUES
('Enterprise Portal Development', 'Development of a comprehensive enterprise portal system for internal and external users', '2024-01-01', '2024-12-31', 500000.00, 'ACTIVE', 2, 2, 'PROJ001', 1, 2000.00),
('Digital Transformation Initiative', 'Organization-wide digital transformation covering all business processes', '2024-02-01', '2025-01-31', 1200000.00, 'PLANNING', 6, 5, 'PROJ002', 1, 4500.00),
('Customer Analytics Platform', 'Implementation of advanced customer analytics and reporting platform', '2024-03-15', '2024-09-30', 350000.00, 'ACTIVE', 2, 2, 'PROJ003', 2, 1800.00),
('Mobile Application Redesign', 'Complete redesign of existing mobile application for improved user experience', '2024-04-01', '2024-10-31', 450000.00, 'PLANNING', 3, 2, 'PROJ004', 2, 2200.00),
('Financial System Upgrade', 'Upgrade of financial management and accounting systems', '2024-05-01', '2024-11-30', 600000.00, 'PLANNING', 4, 3, 'PROJ005', 1, 2800.00);
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocated_hours_per_week, assignment_start_date, assignment_end_date, is_active) VALUES
(1, 2, 'Project Lead', 40.00, '2024-01-01', '2024-12-31', TRUE),
(1, 3, 'Senior Developer', 35.00, '2024-01-01', '2024-12-31', TRUE),
(1, 8, 'Backend Developer', 40.00, '2024-01-01', '2024-12-31', TRUE),
(2, 6, 'Project Director', 40.00, '2024-02-01', '2025-01-31', TRUE),
(2, 2, 'Technical Consultant', 20.00, '2024-02-01', '2025-01-31', TRUE),
(3, 2, 'Technical Lead', 30.00, '2024-03-15', '2024-09-30', TRUE),
(3, 8, 'Data Engineer', 40.00, '2024-03-15', '2024-09-30', TRUE),
(4, 3, 'Project Manager', 40.00, '2024-04-01', '2024-10-31', TRUE),
(5, 4, 'Finance Lead', 40.00, '2024-05-01', '2024-11-30', TRUE),
(5, 2, 'Technical Advisor', 15.00, '2024-05-01', '2024-11-30', TRUE);
INSERT INTO tasks (project_id, assigned_to_employee_id, task_title, task_description, task_status, priority_level, due_date, estimated_duration_hours) VALUES
(1, 2, 'System Architecture Design', 'Design the overall system architecture and technology stack for the enterprise portal', 'COMPLETED', 1, '2024-02-15', 80.00),
(1, 3, 'Backend API Development', 'Develop RESTful APIs for portal functionality', 'IN_PROGRESS', 1, '2024-06-30', 400.00),
(1, 8, 'Database Schema Development', 'Design and implement comprehensive database schema', 'COMPLETED', 1, '2024-03-15', 120.00),
(2, 6, 'Process Analysis and Mapping', 'Analyze existing business processes and map digital requirements', 'IN_PROGRESS', 1, '2024-07-31', 300.00),
(2, 2, 'Technology Stack Evaluation', 'Evaluate and recommend appropriate technology stack', 'COMPLETED', 2, '2024-03-30', 60.00),
(3, 2, 'Analytics Framework Design', 'Design the analytics framework and data model', 'IN_PROGRESS', 2, '2024-05-31', 180.00),
(3, 8, 'ETL Pipeline Development', 'Develop ETL processes for data integration', 'PENDING', 2, '2024-07-31', 250.00),
(4, 3, 'User Experience Research', 'Conduct comprehensive UX research for mobile redesign', 'PENDING', 2, '2024-05-31', 100.00),
(5, 4, 'Financial System Assessment', 'Assess current financial systems and identify upgrade requirements', 'COMPLETED', 1, '2024-05-30', 90.00),
(5, 2, 'Integration Planning', 'Plan integration between existing and new systems', 'IN_PROGRESS', 1, '2024-08-31', 150.00);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_internal) VALUES
(1, 2, 'Architecture has been approved by technical committee', FALSE),
(1, 3, 'Ready to proceed with implementation', FALSE),
(2, 3, 'Current implementation pace is on schedule', TRUE),
(2, 8, 'Waiting for API specifications finalization', FALSE),
(3, 8, 'Database schema is optimized for performance', FALSE),
(5, 2, 'Technology stack selection is critical for project success', TRUE),
(6, 2, 'Analytics framework design is complete pending stakeholder approval', FALSE),
(10, 2, 'Integration strategy requires coordination between multiple teams', TRUE);
INSERT INTO performance_reviews (employee_id, reviewer_id, review_period_start, review_period_end, overall_rating, technical_skills_rating, communication_rating, teamwork_rating, leadership_rating, review_comments, is_finalized) VALUES
(2, 1, '2023-01-01', '2023-12-31', 4.8, 5.0, 4.5, 5.0, 4.5, 'Excellent technical expertise and strong project leadership demonstrated throughout the year', TRUE),
(3, 2, '2023-01-01', '2023-12-31', 4.5, 4.7, 4.2, 4.5, 4.3, 'Good technical skills with consistent performance on assigned projects', TRUE),
(8, 2, '2023-01-01', '2023-12-31', 4.2, 4.5, 4.0, 4.3, 3.8, 'Solid contributor to team projects with room for improvement in communication', TRUE),
(4, 1, '2023-01-01', '2023-12-31', 4.3, 4.4, 4.2, 4.3, 3.9, 'Strong analytical skills and reliable performance on financial analysis tasks', TRUE),
(5, 1, '2023-01-01', '2023-12-31', 4.1, 3.9, 4.3, 4.2, 3.7, 'Good marketing execution with effective campaign management', TRUE),
(6, 1, '2023-01-01', '2023-12-31', 4.6, 4.5, 4.7, 4.8, 4.7, 'Outstanding operations management and team leadership capabilities', FALSE),
(7, 1, '2023-01-01', '2023-12-31', 4.0, 3.8, 4.2, 4.1, 3.6, 'Effective recruiter with good candidate assessment skills', FALSE),
(1, 6, '2023-01-01', '2023-12-31', 4.4, 4.3, 4.5, 4.6, 4.4, 'Strong HR management and employee relations skills demonstrated', FALSE);
INSERT INTO salary_information (employee_id, base_salary, annual_bonus_percentage, effective_date, salary_grade, pay_frequency, is_current) VALUES
(1, 95000.00, 12.5, '2024-01-01', 'M3', 'MONTHLY', TRUE),
(2, 125000.00, 20.0, '2024-01-01', 'M4', 'MONTHLY', TRUE),
(3, 115000.00, 18.0, '2024-01-01', 'M4', 'MONTHLY', TRUE),
(4, 105000.00, 15.0, '2024-01-01', 'M3', 'MONTHLY', TRUE),
(5, 90000.00, 12.0, '2024-01-01', 'M2', 'MONTHLY', TRUE),
(6, 120000.00, 18.0, '2024-01-01', 'M4', 'MONTHLY', TRUE),
(7, 85000.00, 10.0, '2024-01-01', 'M2', 'MONTHLY', TRUE),
(8, 110000.00, 16.0, '2024-01-01', 'M3', 'MONTHLY', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_granted, granted_by_employee_id) VALUES
('app_admin', 'employees', 'SELECT', TRUE, 1),
('app_admin', 'employees', 'INSERT', TRUE, 1),
('app_admin', 'employees', 'UPDATE', TRUE, 1),
('app_admin', 'employees', 'DELETE', TRUE, 1),
('app_admin', 'projects', 'SELECT', TRUE, 1),
('app_admin', 'projects', 'INSERT', TRUE, 1),
('app_admin', 'projects', 'UPDATE', TRUE, 1),
('app_admin', 'projects', 'DELETE', TRUE, 1),
('app_admin', 'salary_information', 'SELECT', TRUE, 1),
('app_admin', 'salary_information', 'UPDATE', TRUE, 1),
('app_user', 'employees', 'SELECT', TRUE, 1),
('app_user', 'projects', 'SELECT', TRUE, 1),
('app_user', 'projects', 'INSERT', TRUE, 1),
('app_user', 'tasks', 'SELECT', TRUE, 1),
('app_user', 'tasks', 'INSERT', TRUE, 1),
('app_user', 'tasks', 'UPDATE', TRUE, 1),
('app_readonly', 'employees', 'SELECT', TRUE, 1),
('app_readonly', 'projects', 'SELECT', TRUE, 1),
('app_readonly', 'tasks', 'SELECT', TRUE, 1),
('app_readonly', 'performance_reviews', 'SELECT', TRUE, 1);
INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values, changed_by_employee_id, ip_address, session_id) VALUES
('departments', 'INSERT', 1, NULL, '{"department_name":"Human Resources","budget_allocation":500000.00}', 1, '192.168.1.100', 'SESSION001'),
('employees', 'INSERT', 1, NULL, '{"first_name":"John","last_name":"Anderson","email":"john.anderson@company.com"}', 1, '192.168.1.100', 'SESSION001'),
('employees', 'INSERT', 2, NULL, '{"first_name":"Sarah","last_name":"Johnson","email":"sarah.johnson@company.com"}', 1, '192.168.1.100', 'SESSION001'),
('projects', 'INSERT', 1, NULL, '{"project_name":"Enterprise Portal Development","budget_amount":500000.00}', 1, '192.168.1.101', 'SESSION002'),
('tasks', 'INSERT', 1, NULL, '{"task_title":"System Architecture Design","task_status":"COMPLETED"}', 2, '192.168.1.102', 'SESSION003'),
('salary_information', 'INSERT', 1, NULL, '{"employee_id":1,"base_salary":95000.00,"is_current":true}', 1, '192.168.1.100', 'SESSION001')