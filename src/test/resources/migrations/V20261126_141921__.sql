DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_type VARCHAR(100),
    acquisition_cost NUMERIC(15, 2),
    inventory_count INTEGER
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON department_resources TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO junior_analyst;
GRANT SELECT ON employees TO junior_analyst;
GRANT SELECT ON projects TO junior_analyst;
GRANT SELECT ON project_tasks TO junior_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC-01', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'LON-02', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'TOK-03', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 1, 85000, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-06-10', 2, 70000, 'Analyst');

INSERT INTO projects VALUES (5001, 'Migration Alpha', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects VALUES (5002, 'Cloud Transition', '2023-02-01', '2024-02-01', 'PLANNING', 1);

INSERT INTO project_tasks VALUES (10001, 5001, 'Database Schema Setup', 1, 40, 35, '2023-03-01 17:00:00');
INSERT INTO project_tasks VALUES (10002, 5001, 'Data Migration Scripts', 2, 80, 0, '2023-04-15 17:00:00');
INSERT INTO project_tasks VALUES (10003, 5002, 'Infrastructure Audit', 1, 20, 15, '2023-03-20 17:00:00');

INSERT INTO department_resources VALUES (9001, 1, 'Server Rack', 15000.00, 5);
INSERT INTO department_resources VALUES (9002, 1, 'Development Laptop', 2500.00, 20);

INSERT INTO employee_performance VALUES (20001, 101, '2023-01-05', 5, 'Manager Dave', 'Excellent performance on legacy systems.');
INSERT INTO employee_performance VALUES (20002, 102, '2023-01-05', 4, 'Manager Dave', 'Strong technical growth observed.');

INSERT INTO project_assignments VALUES (30001, 101, 5001, 'Lead', 120);
INSERT INTO project_assignments VALUES (30002, 102, 5001, 'Contributor', 150);
INSERT INTO project_assignments VALUES (30003, 101, 5002, 'Lead', 60);

ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE employees ADD COLUMN status_flags INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE department_resources ADD COLUMN lifecycle_status VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN feedback_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_log_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN salary_adjustment NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN daily_standup_attended BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN acquisition_date DATE;
ALTER TABLE employee_performance ADD COLUMN peer_review_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_remaining INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE department_resources ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE employee_performance ADD COLUMN total_bonus_earned NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN remote_work_ratio NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_id VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN storage_location VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_signature VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_link TEXT;
ALTER TABLE projects ADD COLUMN complexity_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN condition_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN soft_skills_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_ownership_date DATE;
ALTER TABLE departments ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employee_performance ADD COLUMN potential_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN final_evaluation_note TEXT