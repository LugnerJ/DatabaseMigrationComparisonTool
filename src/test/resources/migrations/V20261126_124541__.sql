DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    employment_type VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_start_date DATE,
    assignment_end_date DATE
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_lead;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
GRANT SELECT ON projects TO project_lead;
GRANT SELECT ON employees TO project_lead;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 400000.00, TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-10', 85000.00, 1, 'Software Engineer', 'Full-time');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2019-05-15', 92000.00, 1, 'Lead Developer', 'Full-time');
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', '2021-02-20', 70000.00, 2, 'Marketing Lead', 'Full-time');
INSERT INTO employees VALUES (104, 'Alice', 'Brown', 'abrown@corp.com', '2022-03-01', 65000.00, 3, 'Recruiter', 'Full-time');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', '2018-08-12', 78000.00, 4, 'Sales Associate', 'Full-time');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'Active');
INSERT INTO projects VALUES (2, 'Brand Overhaul', '2023-02-01', '2023-06-30', 2, 2, 'Planning');
INSERT INTO projects VALUES (3, 'System Integration', '2023-04-01', '2024-04-01', 5, 1, 'Active');

INSERT INTO project_tasks VALUES (1, 1, 'Analyze legacy database', 101, 40, 5, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (2, 1, 'Draft migration script', 102, 80, 8, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (3, 2, 'Design new logo', 103, 20, 3, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (4, 3, 'Connect ERP systems', 101, 120, 9, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (5, 3, 'Verify data integrity', 102, 60, 7, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Backend Engineer', '2023-01-01', NULL);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Team Lead', '2023-01-01', NULL);
INSERT INTO project_assignments VALUES (3, 2, 103, 'Marketing Manager', '2023-02-01', NULL);
INSERT INTO project_assignments VALUES (4, 3, 101, 'System Architect', '2023-04-01', NULL);
INSERT INTO project_assignments VALUES (5, 3, 102, 'Integration Lead', '2023-04-01', NULL);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN remote_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id)