DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    head_of_department VARCHAR(100),
    office_location VARCHAR(200),
    performance_score INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_service INT,
    last_review_date DATE,
    access_level INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES employees(id),
    title VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated INT,
    description TEXT,
    milestone_count INT,
    completion_percentage INT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_employee_id INT REFERENCES employees(id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INT,
    estimated_hours INT,
    actual_hours INT,
    task_notes TEXT,
    dependency_task_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst;
GRANT SELECT ON employees TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON project_tasks TO analyst;

INSERT INTO departments (name, budget, internal_code, head_of_department, office_location, performance_score) VALUES ('Engineering', 500000.00, 'ENG-001', 'Alice Smith', 'Building A', 9);
INSERT INTO departments (name, budget, internal_code, head_of_department, office_location, performance_score) VALUES ('Marketing', 250000.00, 'MKT-002', 'Bob Jones', 'Building B', 8);
INSERT INTO departments (name, budget, internal_code, head_of_department, office_location, performance_score) VALUES ('Human Resources', 150000.00, 'HR-003', 'Charlie Brown', 'Building C', 7);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager, years_of_service, last_review_date, access_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 120000, 'Director', TRUE, 4, '2023-12-01', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager, years_of_service, last_review_date, access_level) VALUES (1, 'John', 'Doe', 'john@company.com', '2021-03-10', 95000, 'Lead Developer', FALSE, 3, '2023-11-15', 3);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager, years_of_service, last_review_date, access_level) VALUES (2, 'Eve', 'White', 'eve@company.com', '2022-05-20', 85000, 'Marketing Lead', TRUE, 2, '2023-10-10', 4);

INSERT INTO projects (owner_id, title, start_date, estimated_end_date, status, priority, budget_allocated, description, milestone_count, completion_percentage, is_confidential, project_category) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 1, 100000, 'Migrating core infrastructure to cloud.', 10, 25, FALSE, 'Infrastructure');
INSERT INTO projects (owner_id, title, start_date, estimated_end_date, status, priority, budget_allocated, description, milestone_count, completion_percentage, is_confidential, project_category) VALUES (3, 'Summer Campaign', '2024-06-01', '2024-08-31', 'Planning', 2, 50000, 'Ad campaign for summer sales.', 5, 0, FALSE, 'Marketing');

INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, is_completed, priority_level, estimated_hours, actual_hours, task_notes, dependency_task_id) VALUES (1, 2, 'Setup AWS environment', '2024-02-15', TRUE, 1, 40, 35, 'Used terraform.', NULL);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, due_date, is_completed, priority_level, estimated_hours, actual_hours, task_notes, dependency_task_id) VALUES (1, 2, 'Database Migration', '2024-03-30', FALSE, 1, 80, 0, 'Requires full backup.', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_count INT;
ALTER TABLE projects ADD COLUMN software_stack TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN meeting_room_count INT;
ALTER TABLE departments ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN task_complexity_score INT;