DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    description TEXT,
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('John', 'Doe', 1, 'john.doe@corp.com', 85000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Jane', 'Smith', 1, 'jane.smith@corp.com', 92000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Alice', 'Brown', 2, 'alice.brown@corp.com', 75000);

INSERT INTO projects (name, manager_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (name, manager_id, status) VALUES ('Brand Refresh', 3, 'Planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Setup VPC', 1, 'Configure network architecture');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Database Migration', 2, 'Move data to RDS');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(200);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN exit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN status_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN wiki_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_comment_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE departments ADD COLUMN iso_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN certification_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills_list VARCHAR(1000);
ALTER TABLE employees ADD COLUMN certifications_list VARCHAR(1000);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN vacation_plan_id INTEGER;