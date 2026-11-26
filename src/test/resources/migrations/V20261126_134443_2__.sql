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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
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
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000);
INSERT INTO projects (title, description, manager_id, status) VALUES ('Database Migration', 'Migrating legacy systems to PostgreSQL', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Schema Design', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Data Import', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Testing', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Optimization', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Documentation', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Backup Strategy', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'User Training', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Security Review', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Reporting', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'CI/CD Pipeline', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Audit Logs', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Error Handling', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Performance Monitoring', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Scaling Infrastructure', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Latency Analysis', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Query Profiling', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Index Tuning', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Schema Versioning', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Data Sanitization', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'API Integration', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Unit Testing', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Integration Testing', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Deployment Scripting', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Environment Setup', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Code Review', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Final Build', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Post-Mortem', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Feedback Collection', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Stakeholder Presentation', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Project Sign-off', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Cleanup', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Archiving', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Knowledge Transfer', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Final Report', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Team Debrief', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Hardware Decommissioning', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Software License Update', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Security Patching', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Network Configuration', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Load Balancing', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Firewall Rules', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Access Control Review', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Log Rotation', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Alerting System', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Dashboard Setup', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Capacity Planning', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Disaster Recovery Plan', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Failover Testing', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Backup Validation', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Compliance Check', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Internal Audit', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Client Communication', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Training Material', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Support Setup', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Handover', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Project Closeout', 1, 1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ADD CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(id);
ALTER TABLE project_members ADD CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(id);
ALTER TABLE project_tasks ADD CONSTRAINT fk_assigned_emp FOREIGN KEY (assigned_to) REFERENCES employees(id);
ALTER TABLE employees ADD CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(id);
ALTER TABLE projects ADD CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(id)