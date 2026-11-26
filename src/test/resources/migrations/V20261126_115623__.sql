DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    milestone_name VARCHAR(100),
    due_date DATE,
    status VARCHAR(20)
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role VARCHAR(50),
    allocation_percentage INTEGER
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO application_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO application_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO application_manager;
GRANT ALL PRIVILEGES ON TABLE employee_performance TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_manager;

GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_milestones TO report_viewer;
GRANT SELECT ON TABLE employee_performance TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000, 1, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2019-05-20', 92000, 1, TRUE);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@example.com', '2021-03-10', 65000, 2, TRUE);

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 102);

INSERT INTO project_milestones VALUES (1, 1, 'Design Phase', '2023-03-01', 'Completed');
INSERT INTO project_milestones VALUES (2, 1, 'Development Phase', '2023-09-01', 'In Progress');
INSERT INTO project_milestones VALUES (3, 2, 'Market Research', '2023-08-15', 'Pending');

INSERT INTO employee_performance VALUES (1, 101, '2023-12-01', 5, 'Excellent leadership.');
INSERT INTO employee_performance VALUES (2, 102, '2023-12-01', 4, 'Great technical skills.');
INSERT INTO employee_performance VALUES (3, 103, '2023-12-01', 3, 'Solid performance.');

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead', 100);
INSERT INTO project_assignments VALUES (2, 102, 1, 'Developer', 50);
INSERT INTO project_assignments VALUES (3, 103, 2, 'Analyst', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employee_performance ADD COLUMN training_attended BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN priority_order INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN location_site VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN career_goals TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN technical_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_resources INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_due DATE;
ALTER TABLE project_assignments ADD COLUMN bonus_amount NUMERIC(10, 2)