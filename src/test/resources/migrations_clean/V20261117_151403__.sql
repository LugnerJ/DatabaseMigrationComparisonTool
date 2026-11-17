DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_resources;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_structures;
DROP TABLE IF EXISTS operational_projects;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_structures (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE,
    head_of_department VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE operational_projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INTEGER REFERENCES department_structures(dept_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary DECIMAL(12, 2),
    dept_id INTEGER REFERENCES department_structures(dept_id),
    job_role VARCHAR(100)
);

CREATE TABLE project_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    resource_type VARCHAR(50),
    procurement_cost DECIMAL(12, 2),
    project_id INTEGER REFERENCES operational_projects(project_id),
    last_maintenance_date DATE
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(employee_id),
    project_id INTEGER REFERENCES operational_projects(project_id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES operational_projects(project_id),
    task_description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER,
    priority_score FLOAT,
    complexity_index INTEGER,
    risk_factor FLOAT,
    milestone_marker BOOLEAN DEFAULT FALSE,
    submission_link VARCHAR(1024),
    metadata_info TEXT,
    reference_id VARCHAR(100),
    reviewer_id INTEGER REFERENCES employee_details(employee_id),
    approval_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON department_structures TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON operational_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_resources TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON department_structures TO data_analyst_user;
GRANT SELECT ON operational_projects TO data_analyst_user;
GRANT SELECT ON employee_details TO data_analyst_user;
GRANT SELECT ON project_resources TO data_analyst_user;
GRANT SELECT ON employee_assignments TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE operational_projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE operational_projects ADD COLUMN region VARCHAR(50);
ALTER TABLE operational_projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE operational_projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE operational_projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;

ALTER TABLE employee_details ADD COLUMN performance_rating FLOAT;
ALTER TABLE employee_details ADD COLUMN office_location VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN security_clearance_level INTEGER;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN optimization_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN system_log_id VARCHAR(50);

INSERT INTO department_structures (dept_id, dept_name, dept_code, head_of_department, budget_allocation) VALUES (1, 'Engineering', 'ENG-01', 'John Doe', 500000.00);
INSERT INTO department_structures (dept_id, dept_name, dept_code, head_of_department, budget_allocation) VALUES (2, 'Marketing', 'MKT-01', 'Jane Smith', 250000.00);
INSERT INTO department_structures (dept_id, dept_name, dept_code, head_of_department, budget_allocation) VALUES (3, 'Human Resources', 'HR-01', 'Alice Brown', 150000.00);
INSERT INTO department_structures (dept_id, dept_name, dept_code, head_of_department, budget_allocation) VALUES (4, 'Sales', 'SLS-01', 'Bob White', 300000.00);
INSERT INTO department_structures (dept_id, dept_name, dept_code, head_of_department, budget_allocation) VALUES (5, 'Research', 'RES-01', 'Charlie Green', 400000.00);

INSERT INTO operational_projects (project_title, start_date, dept_id, status, priority_level) VALUES ('Cloud Migration', '2024-01-01', 1, 'active', 5);
INSERT INTO operational_projects (project_title, start_date, dept_id, status, priority_level) VALUES ('Market Expansion', '2024-02-15', 2, 'planned', 3);
INSERT INTO operational_projects (project_title, start_date, dept_id, status, priority_level) VALUES ('Staff Training', '2024-03-01', 3, 'pending', 2);
INSERT INTO operational_projects (project_title, start_date, dept_id, status, priority_level) VALUES ('Quarterly Sales', '2024-04-10', 4, 'active', 4);
INSERT INTO operational_projects (project_title, start_date, dept_id, status, priority_level) VALUES ('AI Research', '2024-05-01', 5, 'active', 5);

INSERT INTO employee_details (first_name, last_name, email, hire_date, salary, dept_id, job_role) VALUES ('Mark', 'Zucker', 'm.zucker@company.com', '2020-01-01', 95000.00, 1, 'Dev');
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary, dept_id, job_role) VALUES ('Sarah', 'Connor', 's.connor@company.com', '2021-06-15', 88000.00, 1, 'Lead Dev');
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary, dept_id, job_role) VALUES ('Peter', 'Parker', 'p.parker@company.com', '2022-02-20', 75000.00, 2, 'Marketing');
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary, dept_id, job_role) VALUES ('Bruce', 'Banner', 'b.banner@company.com', '2019-11-05', 120000.00, 5, 'Scientist');
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary, dept_id, job_role) VALUES ('Natasha', 'Romanoff', 'n.romanoff@company.com', '2023-01-10', 92000.00, 4, 'Sales');