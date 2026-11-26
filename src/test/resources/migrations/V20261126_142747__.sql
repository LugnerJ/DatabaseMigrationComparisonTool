DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id),
    total_estimated_hours INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_rating INTEGER,
    task_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'NYC', 5000000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Marketing', 'SF', 2000000);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (3, 'HR', 'CHI', 500000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, '2021-03-22', 105000, 'Engineering Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Alice', 'Brown', 'alice@company.com', 2, '2019-07-10', 85000, 'Marketing Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id, total_estimated_hours) VALUES (50, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1, 102, 2000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id, total_estimated_hours) VALUES (51, 'Brand Refresh', '2024-02-01', '2024-06-30', 'Planned', 2, 103, 500);
INSERT INTO tasks (task_id, project_id, title, assigned_to, due_date, difficulty_rating) VALUES (1001, 50, 'Database Schema Design', 101, '2024-03-01', 5);
INSERT INTO tasks (task_id, project_id, title, assigned_to, due_date, difficulty_rating) VALUES (1002, 50, 'Load Testing', 102, '2024-04-15', 4);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (1, 50, 101, 'Lead Developer', 1500, '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, start_date) VALUES (2, 50, 102, 'Project Lead', 500, '2024-01-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_man_days INTEGER;
ALTER TABLE tasks ADD COLUMN actual_man_days INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archiver_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN key_card_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN access_code_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN locked_by INTEGER;
ALTER TABLE tasks ADD COLUMN locked_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN total_experience_years INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN equipment_return_date DATE;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN allergy_information TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_auditable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_billing_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;