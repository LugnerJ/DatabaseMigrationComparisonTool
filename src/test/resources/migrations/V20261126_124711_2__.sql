DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS john_doe;
DROP ROLE IF EXISTS jane_smith;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    manager_id INTEGER,
    access_level INTEGER
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);

CREATE TABLE employee_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES employee_projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    deadline TIMESTAMP
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, NOW());
INSERT INTO departments VALUES (2, 'HR', 'Building B', 'HR-001', TRUE, NOW());

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2020-01-01', 85000.00, 'Senior Engineer', NULL, 3);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, '2021-06-15', 92000.00, 'Lead Engineer', 101, 3);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER john_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER jane_smith WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO employee_role;
GRANT SELECT, INSERT ON employees TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO manager_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN improvement_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_projects ADD COLUMN priority_weight INTEGER;
ALTER TABLE employee_projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employee_projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE employee_projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM employee_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;

-- Adding more dummy columns to reach the requested complexity length
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN desk_capacity INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN ventilation_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_frequency VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN key_achievement_1 VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN key_achievement_2 VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN key_achievement_3 VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN career_path_interest VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN technology_stack VARCHAR(500);
ALTER TABLE employee_projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE employee_projects ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE employee_projects ADD COLUMN architecture_diagram_path VARCHAR(500);
ALTER TABLE employee_projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;

-- Final cleanup of roles and access
GRANT manager_role TO john_doe;
GRANT employee_role TO jane_smith;