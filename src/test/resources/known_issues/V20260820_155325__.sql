DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS readonly_user;
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE migration_db TO app_user;
GRANT CONNECT ON DATABASE migration_db TO readonly_user;
GRANT CONNECT ON DATABASE migration_db TO admin_user;

DROP TABLE IF EXISTS organizations CASCADE;
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    headquarters_country VARCHAR(100),
    founding_year INTEGER,
    employee_count INTEGER
);

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department_head_name VARCHAR(255),
    is_operational BOOLEAN DEFAULT TRUE,
    UNIQUE(organization_id, department_name)
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    position_title VARCHAR(150),
    manager_id INTEGER REFERENCES employees(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20),
    employment_type VARCHAR(50)
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    department_id INTEGER NOT NULL REFERENCES departments(id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'planning',
    project_manager_id INTEGER REFERENCES employees(id),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level VARCHAR(20),
    expected_roi NUMERIC(8, 2),
    UNIQUE(organization_id, project_name)
);

DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    UNIQUE(project_id, employee_id)
);

DROP TABLE IF EXISTS performance_reviews CASCADE;
CREATE TABLE performance_reviews (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    reviewer_id INTEGER NOT NULL REFERENCES employees(id),
    review_date DATE NOT NULL,
    rating NUMERIC(3, 1) NOT NULL,
    comments TEXT,
    strengths VARCHAR(500),
    areas_for_improvement VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS salary_adjustments CASCADE;
CREATE TABLE salary_adjustments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    previous_salary NUMERIC(10, 2) NOT NULL,
    new_salary NUMERIC(10, 2) NOT NULL,
    adjustment_date DATE NOT NULL,
    reason VARCHAR(255),
    approved_by_employee_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS audit_logs CASCADE;
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action VARCHAR(50) NOT NULL,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performed_by_user VARCHAR(100),
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45)
);

DROP TABLE IF EXISTS training_programs CASCADE;
CREATE TABLE training_programs (
    id SERIAL PRIMARY KEY,
    program_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE NOT NULL,
    end_date DATE,
    instructor_name VARCHAR(255),
    max_participants INTEGER,
    cost_per_participant NUMERIC(8, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS training_enrollments CASCADE;
CREATE TABLE training_enrollments (
    id SERIAL PRIMARY KEY,
    training_program_id INTEGER NOT NULL REFERENCES training_programs(id),
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    completion_date DATE,
    status VARCHAR(50) DEFAULT 'enrolled',
    final_score NUMERIC(5, 2),
    UNIQUE(training_program_id, employee_id)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_organization ON projects(organization_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer ON performance_reviews(reviewer_id);
CREATE INDEX idx_salary_adjustments_employee ON salary_adjustments(employee_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_training_enrollments_program ON training_enrollments(training_program_id);
CREATE INDEX idx_training_enrollments_employee ON training_enrollments(employee_id);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO app_user;
GRANT SELECT, INSERT, UPDATE ON salary_adjustments TO app_user;
GRANT SELECT, INSERT, UPDATE ON training_programs TO app_user;
GRANT SELECT, INSERT, UPDATE ON training_enrollments TO app_user;

GRANT SELECT ON organizations TO readonly_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON performance_reviews TO readonly_user;
GRANT SELECT ON salary_adjustments TO readonly_user;
GRANT SELECT ON training_programs TO readonly_user;
GRANT SELECT ON training_enrollments TO readonly_user;

GRANT ALL PRIVILEGES ON organizations TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
GRANT ALL PRIVILEGES ON performance_reviews TO admin_user;
GRANT ALL PRIVILEGES ON salary_adjustments TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;
GRANT ALL PRIVILEGES ON training_programs TO admin_user;
GRANT ALL PRIVILEGES ON training_enrollments TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO organizations (name, description, headquarters_country, founding_year, employee_count) VALUES ('TechCorp International', 'A leading global technology company focused on delivering innovative solutions', 'United States', 2005, 5000);
INSERT INTO organizations (name, description, headquarters_country, founding_year, employee_count) VALUES ('InnovateLabs Europe', 'European innovation and research center specializing in cutting-edge technologies', 'Germany', 2010, 1200);

INSERT INTO departments (organization_id, department_name, budget, department_head_name, is_operational) VALUES (1, 'Software Engineering', 5000000.00, 'John Smith', TRUE);
INSERT INTO departments (organization_id, department_name, budget, department_head_name, is_operational) VALUES (1, 'Human Resources', 800000.00, 'Sarah Johnson', TRUE);
INSERT INTO departments (organization_id, department_name, budget, department_head_name, is_operational) VALUES (1, 'Sales and Marketing', 3500000.00, 'Michael Brown', TRUE);
INSERT INTO departments (organization_id, department_name, budget, department_head_name, is_operational) VALUES (2, 'Research and Development', 2500000.00, 'Dr. Klaus Mueller', TRUE);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, is_active, phone_number, employment_type) VALUES ('John', 'Smith', 'john.smith@techcorp.com', 1, '2015-03-15', 125000.00, 'Senior Software Engineer', TRUE, '+1-555-0101', 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, manager_id, is_active, phone_number, employment_type) VALUES ('Alice', 'Williams', 'alice.williams@techcorp.com', 1, '2018-07-22', 105000.00, 'Software Engineer', 1, TRUE, '+1-555-0102', 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, manager_id, is_active, phone_number, employment_type) VALUES ('Bob', 'Davis', 'bob.davis@techcorp.com', 1, '2019-01-10', 98000.00, 'Junior Software Engineer', 1, TRUE, '+1-555-0103', 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, is_active, phone_number, employment_type) VALUES ('Sarah', 'Johnson', 'sarah.johnson@techcorp.com', 2, '2012-05-01', 95000.00, 'HR Manager', TRUE, '+1-555-0104', 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, manager_id, is_active, phone_number, employment_type) VALUES ('Michael', 'Brown', 'michael.brown@techcorp.com', 3, '2014-09-15', 130000.00, 'Sales Director', 4, TRUE, '+1-555-0105', 'Full-time');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, is_active, phone_number, employment_type) VALUES ('Dr. Klaus', 'Mueller', 'klaus.mueller@innovatelabs.com', 4, '2011-02-20', 140000.00, 'Head of Research and Development', TRUE, '+49-30-0106', 'Full-time');

INSERT INTO projects (project_name, organization_id, department_id, start_date, end_date, budget, status, project_manager_id, description, priority_level, expected_roi) VALUES ('Enterprise Portal Migration', 1, 1, '2023-01-15', '2024-06-30', 2500000.00, 'in_progress', 1, 'Complete migration of legacy systems to cloud infrastructure', 'high', 350.00);
INSERT INTO projects (project_name, organization_id, department_id, start_date, end_date, budget, status, project_manager_id, description, priority_level, expected_roi) VALUES ('AI-Driven Analytics Platform', 2, 4, '2023-06-01', '2025-03-31', 1800000.00, 'planning', 6, 'Development of advanced analytics using machine learning algorithms', 'critical', 425.50);

INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_on_project, allocation_percentage) VALUES (1, 1, '2023-01-15', 'Technical Lead', 100.00);
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_on_project, allocation_percentage) VALUES (1, 2, '2023-01-20', 'Senior Developer', 85.00);
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_on_project, allocation_percentage) VALUES (1, 3, '2023-02-01', 'Junior Developer', 75.00);
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_on_project, allocation_percentage) VALUES (2, 6, '2023-06-01', 'Research Lead', 100.00);

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, comments, strengths, areas_for_improvement) VALUES (2, 1, '2023-11-15', 4.5, 'Excellent performance and strong technical skills demonstrated throughout the year', 'Problem-solving, Communication, Technical expertise', 'Time management, Leadership development');
INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, comments, strengths, areas_for_improvement) VALUES (3, 1, '2023-11-20', 4.0, 'Good progress with some areas for continued development', 'Learning ability, Team collaboration, Attention to detail', 'Initiative, Independent problem-solving');

INSERT INTO salary_adjustments (employee_id, previous_salary, new_salary, adjustment_date, reason, approved_by_employee_id) VALUES (2, 105000.00, 112000.00, '2023-07-01', 'Annual merit increase based on exceptional performance', 1);
INSERT INTO salary_adjustments (employee_id, previous_salary, new_salary, adjustment_date, reason, approved_by_employee_id) VALUES (3, 98000.00, 104500.00, '2023-07-01', 'Annual merit increase and promotion to mid-level engineer', 1);

INSERT INTO training_programs (program_name, description, department_id, start_date, end_date, instructor_name, max_participants, cost_per_participant) VALUES ('Advanced PostgreSQL Administration', 'Comprehensive training covering advanced database administration techniques and optimization strategies for production environments', 1, '2024-02-01', '2024-03-31', 'Dr. Database Expert', 20, 1500.00);
INSERT INTO training_programs (program_name, description, department_id, start_date, end_date, instructor_name, max_participants, cost_per_participant) VALUES ('Cloud Architecture Fundamentals', 'Introduction to modern cloud architecture patterns and best practices for scalable systems', 1, '2024-03-15', '2024-05-15', 'Cloud Solutions Architect', 25, 2000.00);
INSERT INTO training_programs (program_name, description, department_id, start_date, end_date, instructor_name, max_participants, cost_per_participant) VALUES ('Leadership Development Program', 'Executive training for management and leadership skills enhancement with focus on organizational excellence', 3, '2024-04-01', '2024-06-30', 'Leadership Consultant', 15, 3500.00);

INSERT INTO training_enrollments (training_program_id, employee_id, enrollment_date, status) VALUES (1, 1, '2024-01-10', 'enrolled');
INSERT INTO training_enrollments (training_program_id, employee_id, enrollment_date, status) VALUES (1, 2, '2024-01-12', 'enrolled');
INSERT INTO training_enrollments (training_program_id, employee_id, enrollment_date, status) VALUES (2, 3, '2024-02-15', 'enrolled');
INSERT INTO training_enrollments (training_program_id, employee_id, enrollment_date, completion_date, status, final_score) VALUES (1, 5, '2023-12-01', '2024-01-20', 'completed', 92.50);

INSERT INTO audit_logs (table_name, record_id, action, performed_by_user, old_values, new_values, ip_address) VALUES ('employees', 2, 'UPDATE', 'admin_user', 'salary: 105000.00', 'salary: 112000.00', '192.168.1.100');
INSERT INTO audit_logs (table_name, record_id, action, performed_by_user, new_values, ip_address) VALUES ('projects', 1, 'INSERT', 'admin_user', 'project_name: Enterprise Portal Migration, status: in_progress', '192.168.1.101');