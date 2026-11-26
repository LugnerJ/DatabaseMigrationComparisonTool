DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, status) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 85000, '2020-01-15', 1, 'ACTIVE');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, status) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 95000, '2019-05-20', 1, 'ACTIVE');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, status) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@example.com', 60000, '2021-03-10', 2, 'ACTIVE');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (101, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (102, 'Data Warehousing', '2023-06-01', '2024-06-01', 2, 1);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (1001, 101, 'Setup DB', 20, 15, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (1002, 101, 'Schema Design', 40, 35, 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (1003, 102, 'ETL Pipeline', 100, 0, 'PENDING');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, assigned_date) VALUES (5001, 1, 101, 'Lead', '2023-01-02');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, assigned_date) VALUES (5002, 2, 102, 'Architect', '2023-06-05');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, assigned_date) VALUES (5003, 3, 101, 'QA', '2023-02-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects RENAME COLUMN priority_level TO importance_score;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN salary TO base_compensation;
ALTER TABLE staff_members ADD COLUMN tax_id VARCHAR(15);
ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN experience_years INTEGER;
ALTER TABLE staff_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(5);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE staff_members ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN education_degree VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE staff_members ADD COLUMN license_number VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workspace_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN fitness_score INTEGER;
ALTER TABLE staff_members ADD COLUMN commute_time_minutes INTEGER;
ALTER TABLE staff_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE staff_members ADD COLUMN training_completion_date DATE;
ALTER TABLE staff_members ADD COLUMN bonus_tier VARCHAR(10);
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20)