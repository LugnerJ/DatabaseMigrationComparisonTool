DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_roles;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(200),
    budget NUMERIC(15, 2)
);
CREATE TABLE company_projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(250),
    start_date DATE,
    end_date DATE,
    priority_level INT
);
CREATE TABLE department_roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT,
    address TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    estimated_hours INT,
    status VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES company_projects(project_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT,
    project_id INT,
    role_id INT,
    assigned_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES company_projects(project_id),
    FOREIGN KEY (role_id) REFERENCES department_roles(role_id)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_roles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_details TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO admin_user;
GRANT SELECT ON TABLE employees TO auditor_user;
GRANT SELECT ON TABLE departments TO auditor_user;
GRANT SELECT ON TABLE company_projects TO auditor_user;
GRANT SELECT ON TABLE department_roles TO auditor_user;
GRANT SELECT ON TABLE employee_details TO auditor_user;
GRANT SELECT ON TABLE project_tasks TO auditor_user;
GRANT SELECT ON TABLE project_assignments TO auditor_user;
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, manager_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, NULL);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, manager_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 101);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level) VALUES (502, 'Security Hardening', '2023-06-01', '2024-06-01', 2);
INSERT INTO department_roles (role_id, role_name, department_id) VALUES (901, 'Lead Developer', 1);
INSERT INTO department_roles (role_id, role_name, department_id) VALUES (902, 'Recruiter', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1001, 501, 'Design Schema', 40, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1002, 501, 'Data Migration', 120, 'In Progress');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_id, assigned_date) VALUES (2001, 101, 501, 901, '2023-01-10');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_id, assigned_date) VALUES (2002, 102, 501, 901, '2023-02-15');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE company_projects ADD COLUMN lead_employee_id INT;
ALTER TABLE company_projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN updated_by INT;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN highest_education VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE department_roles ADD COLUMN salary_band_min NUMERIC(12, 2);
ALTER TABLE department_roles ADD COLUMN salary_band_max NUMERIC(12, 2);
ALTER TABLE department_roles ADD COLUMN is_remote_allowed BOOLEAN;
ALTER TABLE department_roles ADD COLUMN required_years_experience INT;
ALTER TABLE department_roles ADD COLUMN core_skill_set TEXT;
ALTER TABLE department_roles ADD COLUMN soft_skill_requirements TEXT;
ALTER TABLE department_roles ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE department_roles ADD COLUMN vacation_days_entitlement INT;
ALTER TABLE department_roles ADD COLUMN is_managerial BOOLEAN;
ALTER TABLE department_roles ADD COLUMN reports_to_role_id INT;
ALTER TABLE department_roles ADD COLUMN internal_grade_level INT;
ALTER TABLE department_roles ADD COLUMN department_head_access_level INT;
ALTER TABLE project_assignments ADD COLUMN participation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN access_rights_granted TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_issued TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;
ALTER TABLE project_assignments ADD COLUMN training_requirements_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN review_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_milestone_target DATE;
ALTER TABLE project_assignments ADD COLUMN is_overtime_authorized BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN total_budget_allocated NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN original_contract_id INT;
ALTER TABLE project_assignments ADD COLUMN vendor_contact_id INT;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INT;
ALTER TABLE project_assignments ADD COLUMN incident_report_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_card_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN system_role_id INT;
ALTER TABLE project_assignments ADD COLUMN software_license_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_session_id INT;
ALTER TABLE project_assignments ADD COLUMN evaluation_criteria_id INT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE project_assignments ADD COLUMN is_team_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_specific_role_title VARCHAR(100)