DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(18, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_entry TEXT,
    created_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000, TRUE, 'M', '555-0101', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'alice.smith@corp.com', '2019-03-22', 1, 92000, TRUE, 'Marie', '555-0102', 'Bob Smith');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2021-06-01', 2, 70000, TRUE, 'Alpha', '555-0103', 'Lucy Brown');

INSERT INTO projects VALUES (1, 'Migration Alpha', 500000, '2023-01-01', '2024-01-01', 'active', 'Legacy database migration', 1);
INSERT INTO projects VALUES (2, 'Cloud Expansion', 750000, '2023-06-01', '2024-06-01', 'active', 'Move infrastructure to cloud', 2);

INSERT INTO project_members VALUES (1, 1, 101, 'Lead Engineer');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer');
INSERT INTO project_members VALUES (3, 2, 103, 'Coordinator');

INSERT INTO project_tasks VALUES (1, 1, 'Data Cleaning', 101, 1, '2023-05-01 17:00:00', 40.0, 35.5, 100);
INSERT INTO project_tasks VALUES (2, 1, 'Schema Design', 102, 2, '2023-06-01 17:00:00', 80.0, 82.0, 100);
INSERT INTO project_tasks VALUES (3, 2, 'AWS Setup', 103, 1, '2023-09-01 17:00:00', 120.0, 10.0, 10);

INSERT INTO audit_logs (log_entry, created_by) VALUES ('Database initialized', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Users created', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Departments populated', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Employees added', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Projects and tasks added', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Roles assigned', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Permissions granted', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Migration complete', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Schema extensions applied', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Indices checked', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Validation finished', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('System ready', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Ready for deployment', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Logging enabled', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Cache configuration applied', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('External interfaces secured', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Health checks passed', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Performance metrics monitoring initialized', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Audit trail active', 'admin');
INSERT INTO audit_logs (log_entry, created_by) VALUES ('Final synchronization performed', 'admin')