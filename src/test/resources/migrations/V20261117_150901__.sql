DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    project_manager_id INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 95000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 88000.00, 'Marketing Lead');
INSERT INTO projects (project_name, status, priority, budget) VALUES ('Cloud Migration', 'In Progress', 1, 100000.00);
INSERT INTO projects (project_name, status, priority, budget) VALUES ('Brand Refresh', 'Planning', 2, 50000.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);

ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE project_tasks ADD COLUMN time_spent_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;

INSERT INTO project_tasks (project_id, task_name, description, deadline, priority_level) VALUES (1, 'Database Schema Design', 'Define table structures', '2023-12-01', 'High');
INSERT INTO project_tasks (project_id, task_name, description, deadline, priority_level) VALUES (1, 'API Implementation', 'Build REST endpoints', '2023-12-15', 'High');
INSERT INTO project_tasks (project_id, task_name, description, deadline, priority_level) VALUES (2, 'Logo Design', 'Create vector assets', '2023-11-20', 'Medium');

UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'John';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Jane';
UPDATE projects SET internal_code = 'PROJ-001' WHERE project_name = 'Cloud Migration';
UPDATE projects SET internal_code = 'PROJ-002' WHERE project_name = 'Brand Refresh';

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);

ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INT;

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_documentation_path TEXT;
ALTER TABLE projects ADD COLUMN has_external_contractors BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_rating INT;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_points INT;