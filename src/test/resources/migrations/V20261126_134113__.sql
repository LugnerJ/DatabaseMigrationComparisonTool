DROP TABLE IF EXISTS resource_mappings;
DROP TABLE IF EXISTS feedback_records;
DROP TABLE IF EXISTS workflow_steps;
DROP TABLE IF EXISTS mission_projects;
DROP TABLE IF EXISTS personnel_records;
DROP TABLE IF EXISTS divisions;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE divisions (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(10),
    region VARCHAR(50),
    manager_email VARCHAR(255)
);
CREATE TABLE personnel_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES divisions(dept_id),
    salary NUMERIC(18, 2),
    hire_date DATE,
    performance_score INTEGER,
    role_title VARCHAR(100),
    middle_name VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100)
);
CREATE TABLE mission_projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'Pending',
    manager_id INTEGER REFERENCES personnel_records(emp_id),
    priority_level INTEGER,
    client_name VARCHAR(100),
    budget_total NUMERIC(15, 2)
);
CREATE TABLE workflow_steps (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES mission_projects(project_id),
    task_description TEXT DEFAULT 'No description provided',
    assigned_to INTEGER REFERENCES personnel_records(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    category_code VARCHAR(50),
    severity_level VARCHAR(20),
    completion_percentage INTEGER
);
CREATE TABLE feedback_records (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES workflow_steps(task_id),
    details TEXT,
    author_id INTEGER REFERENCES personnel_records(emp_id),
    created_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    visibility VARCHAR(20) DEFAULT 'public'
);
CREATE TABLE resource_mappings (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES mission_projects(project_id),
    emp_id INTEGER REFERENCES personnel_records(emp_id),
    responsibilities TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_primary BOOLEAN,
    workload_percent INTEGER,
    reporting_manager INTEGER,
    project_phase VARCHAR(50)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON divisions TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON personnel_records TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON mission_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON workflow_steps TO project_manager_user;
GRANT SELECT, INSERT ON feedback_records TO project_manager_user;
GRANT SELECT, INSERT ON resource_mappings TO project_manager_user;
GRANT SELECT ON divisions TO data_analyst_user;
GRANT SELECT ON personnel_records TO data_analyst_user;
GRANT SELECT ON mission_projects TO data_analyst_user;
GRANT SELECT ON workflow_steps TO data_analyst_user;
GRANT SELECT ON feedback_records TO data_analyst_user;
GRANT SELECT ON resource_mappings TO data_analyst_user;
INSERT INTO divisions (dept_id, name, location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO divisions (dept_id, name, location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO personnel_records (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score, role_title) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, 95000, '2020-01-15', 9, 'Senior Engineer');
INSERT INTO personnel_records (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score, role_title) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 2, 85000, '2021-03-22', 8, 'Manager');
INSERT INTO mission_projects (project_id, title, start_date, end_date, status, manager_id, priority_level) VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 102, 1);
INSERT INTO workflow_steps (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, category_code) VALUES (500, 10, 'Setup Kubernetes', 101, '2023-06-01 17:00:00+00', 40, 35, 'DevOps');
INSERT INTO feedback_records (task_id, details, author_id, created_on) VALUES (500, 'Initial setup complete', 101, '2023-05-20 10:00:00+00');
INSERT INTO resource_mappings (project_id, emp_id, responsibilities, assignment_date, is_primary) VALUES (10, 101, 'Lead Architect', '2023-01-05', TRUE)