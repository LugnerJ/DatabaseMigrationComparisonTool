DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role_description TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_type VARCHAR(100),
    hours_allocated INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    assignment_id INT REFERENCES project_assignments(assignment_id),
    task_description TEXT,
    priority INT,
    task_weight REAL,
    is_billable BOOLEAN DEFAULT TRUE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT ON employees TO team_lead;
GRANT SELECT ON projects TO team_lead;
GRANT SELECT ON project_milestones TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_lead;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_number INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INT;
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN regional_code INT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_audit_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN parking_zone_id INT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INT;
ALTER TABLE project_milestones ADD COLUMN documentation_link TEXT;
ALTER TABLE project_milestones ADD COLUMN sign_off_by INT;
ALTER TABLE project_milestones ADD COLUMN sign_off_date DATE;
ALTER TABLE project_milestones ADD COLUMN delay_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN relocation_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INT;
INSERT INTO departments VALUES (1, 'Engineering', 101, 5000000, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 102, 2000000, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 90000, TRUE, 'Lead Engineer', NULL, 'N/A', 'P12345', 'j.doe.alt@corp.com', 5);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-05-15', 75000, TRUE, 'Manager', NULL, 'N/A', 'P67890', 'j.smith.alt@corp.com', 2);
INSERT INTO projects VALUES (1, 'Cloud Migration', 1, 1, '2023-01-01', '2023-12-31', 'Active', 'TechCorp', 1000000, 2, 'ISO27001', 5);
INSERT INTO project_milestones VALUES (1, 1, 'Infrastructure Setup', '2023-03-01', TRUE, 8, 'http://docs.corp', 1, '2023-02-28', 'None');
INSERT INTO project_assignments VALUES (1, 1, 1, 'Architect', 40, 'Kubernetes, Go', 5, 'Excellent performance', TRUE, 1);
INSERT INTO project_tasks VALUES (1, 1, 'Setup clusters', 1, 0.5, TRUE, 20, 15, 'None', 1, CURRENT_TIMESTAMP);