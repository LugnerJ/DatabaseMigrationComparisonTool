DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 5000000, 'ENG01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 2000000, 'MKT01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Human Resources', 'Building A', 500000, 'HR01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Finance', 'Building C', 1000000, 'FIN01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Legal', 'Building C', 750000, 'LEG01');

INSERT INTO employees (first_name, last_name, email, salary, seniority_level, performance_rating) VALUES ('John', 'Doe', 'jdoe@corp.com', 85000, 'Senior', 5);
INSERT INTO employees (first_name, last_name, email, salary, seniority_level, performance_rating) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 92000, 'Lead', 5);
INSERT INTO employees (first_name, last_name, email, salary, seniority_level, performance_rating) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 65000, 'Mid', 4);
INSERT INTO employees (first_name, last_name, email, salary, seniority_level, performance_rating) VALUES ('Alice', 'Davis', 'adavis@corp.com', 72000, 'Mid', 4);
INSERT INTO employees (first_name, last_name, email, salary, seniority_level, performance_rating) VALUES ('Charlie', 'Wilson', 'cwilson@corp.com', 55000, 'Junior', 3);

INSERT INTO projects (project_name, status, priority_level, total_budget) VALUES ('Cloud Migration', 'Active', 'High', 250000);
INSERT INTO projects (project_name, status, priority_level, total_budget) VALUES ('Brand Refresh', 'On Hold', 'Medium', 100000);
INSERT INTO projects (project_name, status, priority_level, total_budget) VALUES ('Internal Audit', 'Active', 'Low', 50000);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Server Setup', 1, 40, 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Data Migration', 2, 120, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Testing', 3, 60, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Logo Design', 4, 30, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Website Copy', 5, 20, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Review Logs', 1, 15, 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Compliance Report', 2, 25, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Security Review', 1, 20, 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Marketing Strategy', 4, 45, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Final Audit', 5, 50, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Final Deployment', 2, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Social Media Campaign', 3, 80, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Internal Policy Update', 1, 35, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Documentation', 5, 40, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Asset Library Creation', 4, 55, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Risk Assessment', 1, 30, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'User Training', 3, 20, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Email Blast Setup', 4, 15, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Stakeholder Meeting', 2, 5, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Post-Launch Analysis', 2, 25, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Customer Feedback Survey', 5, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Final Sign-off', 1, 5, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Resource Offboarding', 1, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Review Analytics', 3, 20, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Submit Final Documents', 5, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Close Tickets', 3, 15, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Campaign Conclusion', 4, 20, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Final Audit Filing', 1, 30, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Archive Logs', 2, 5, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Prepare Case Study', 4, 60, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Close Project', 2, 2, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'System Monitoring', 3, 100, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Final Report Generation', 5, 25, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Compliance Update', 1, 40, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Infrastructure Tuning', 2, 50, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Brand Consistency Check', 4, 15, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Archive Files', 5, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Data Backup', 1, 5, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Launch Review', 3, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Recordkeeping', 2, 15, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'External Audit', 3, 40, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Stakeholder Briefing', 4, 5, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Policy Cleanup', 5, 20, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'DevOps Cleanup', 1, 30, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Final Marketing Asset Review', 3, 20, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Internal Review', 2, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Documentation Sync', 5, 15, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Campaign Summary', 4, 25, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (3, 'Final Legal Sign-off', 1, 10, 0);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'End of Quarter Review', 2, 10, 0);