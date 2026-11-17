DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 5000000, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Sales', 2000000, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 1000000, 'Building C');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (project_id, title, owner_id, status, priority) VALUES (101, 'Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (project_id, title, owner_id, status, priority) VALUES (102, 'Sales Portal', 3, 'Planned', 2);

INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score, estimated_hours) VALUES (1, 101, 1, 'Setup AWS', 5, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score, estimated_hours) VALUES (2, 101, 2, 'Migrate DB', 8, 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, complexity_score, estimated_hours) VALUES (3, 102, 3, 'Design UI', 3, 15);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE departments ADD COLUMN division_code CHAR(5);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE departments ADD COLUMN audit_stamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(255);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50)