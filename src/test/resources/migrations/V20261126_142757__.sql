DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS app_service_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100)
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_service_user;

GRANT SELECT ON TABLE employees TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE project_tasks TO data_analyst_user;
GRANT SELECT ON TABLE project_assignments TO data_analyst_user;
GRANT SELECT ON TABLE departments TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 2500000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 88000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 2, '2019-11-10', 75000.00, 'HR Manager');

INSERT INTO projects (title, description, start_date, status, department_id, priority_level)
VALUES ('Cloud Migration', 'Migrating all services to cloud', '2024-01-01', 'In-Progress', 1, 1);
INSERT INTO projects (title, description, start_date, status, department_id, priority_level)
VALUES ('Internal Training', 'Company wide training program', '2024-02-01', 'Planned', 2, 3);

INSERT INTO project_tasks (project_id, title, estimated_hours, completed, deadline)
VALUES (1, 'Initial Assessment', 40, TRUE, '2024-01-15 17:00:00+00');
INSERT INTO project_tasks (project_id, title, estimated_hours, completed, deadline)
VALUES (1, 'Refactoring Code', 120, FALSE, '2024-06-01 17:00:00+00');
INSERT INTO project_tasks (project_id, title, estimated_hours, completed, deadline)
VALUES (2, 'Drafting Documentation', 20, FALSE, '2024-03-01 17:00:00+00');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Project Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN start_date_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_date_assignment DATE;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automation_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_git_repo VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN epic_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percent NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_method VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN availability_start_time TIME;
ALTER TABLE project_assignments ADD COLUMN availability_end_time TIME;
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN net_segment_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_id_assigned VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE projects ADD COLUMN project_sponsor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN executive_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN manager_approval_ts TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN cross_functional_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN backup_strategy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN rollback_plan_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_factor DECIMAL(5,2);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN shadow_mentor_id INTEGER REFERENCES employees(employee_id)