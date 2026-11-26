DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS auditor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    department_id INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE department_employees (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    PRIMARY KEY (employee_id, department_id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(id),
    deadline DATE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_task_id INTEGER REFERENCES project_tasks(id),
    worker_id INTEGER REFERENCES employees(id),
    work_log_hours NUMERIC(5, 2),
    log_date TIMESTAMP
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_company VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE projects ADD COLUMN legal_compliance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_origin_id INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_factor NUMERIC(3, 1);
ALTER TABLE project_tasks ADD COLUMN team_capacity_needed INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing_path TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN external_vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE department_employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE department_employees ADD COLUMN is_primary_department BOOLEAN;
ALTER TABLE department_employees ADD COLUMN approval_manager_id INTEGER;
ALTER TABLE department_employees ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE department_employees ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE department_employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE department_employees ADD COLUMN training_completion_date DATE;
ALTER TABLE department_employees ADD COLUMN performance_review_score INTEGER;
ALTER TABLE department_employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE department_employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE departments ADD COLUMN green_energy_certified BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_headquarters_city VARCHAR(50);
ALTER TABLE departments ADD COLUMN language_support_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
INSERT INTO departments (name, budget, head_of_department) VALUES ('Research', 500000.00, 'Dr. Aris');
INSERT INTO departments (name, budget, head_of_department) VALUES ('Operations', 750000.00, 'Jane Doe');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('John', 'Smith', 'john.smith@corp.com', '2020-01-15', 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2019-05-20', 'Manager');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Quantum Leap', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Green Horizon', 'Planning', 2);