DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    created_by VARCHAR(50),
    updated_at TIMESTAMP,
    version_id INTEGER,
    archive_status BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000);
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 300000);
INSERT INTO departments VALUES (5, 'Operations', 'Building E', 400000);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-15', 1, 88000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2019-07-22', 2, 75000, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@company.com', '2022-09-01', 3, 70000, TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 'edward@company.com', '2018-11-11', 4, 92000, TRUE);

INSERT INTO projects VALUES (1001, 'Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 101, 'Migrate internal systems');
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-06-01', 'Completed', 103, 'Rebranding the website');
INSERT INTO projects VALUES (1003, 'Q4 Audit', '2023-10-01', '2023-12-01', 'Planned', 105, 'Annual financial audit');

INSERT INTO project_categories VALUES (1, 'Technical');
INSERT INTO project_categories VALUES (2, 'Creative');
INSERT INTO project_categories VALUES (3, 'Admin');

INSERT INTO project_members (project_id, emp_id, role, joined_at) VALUES (1001, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, emp_id, role, joined_at) VALUES (1001, 102, 'Dev', '2023-01-05');
INSERT INTO project_members (project_id, emp_id, role, joined_at) VALUES (1002, 103, 'Manager', '2023-02-01');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, is_completed, estimated_hours) VALUES (1001, 'Schema Design', 101, '2023-02-01', 1, TRUE, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, is_completed, estimated_hours) VALUES (1001, 'Data Cleaning', 102, '2023-03-01', 2, FALSE, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, is_completed, estimated_hours) VALUES (1002, 'Graphic Design', 103, '2023-04-01', 1, TRUE, 120);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN secondary_assigned_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN location_site VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN timezone_offset INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN client_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN stability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN bandwidth_limit_mb INTEGER;
ALTER TABLE project_tasks ADD COLUMN parallel_execution_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN failure_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_scaling_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN server_cluster_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN database_schema_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN api_endpoint_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN data_sovereignty_region VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN traffic_load_balancer_id VARCHAR(20)