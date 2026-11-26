DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT,
    location_code VARCHAR(10),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    department_id INT,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES company_departments(department_id)
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT,
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description TEXT,
    hours_per_week INT,
    CONSTRAINT fk_mem_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_mem_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_title VARCHAR(255),
    task_description TEXT,
    priority_level INT,
    estimated_days INT,
    actual_days INT,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_emp FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE company_departments ADD COLUMN floor_number INT;

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00, TRUE, CURRENT_TIMESTAMP, 'Middle', 10);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 82000.00, TRUE, CURRENT_TIMESTAMP, 'Ann', 20);
INSERT INTO company_departments VALUES (10, 'Engineering', 500000.00, 1, 'US-NY-01', 1);
INSERT INTO company_departments VALUES (20, 'Marketing', 300000.00, 2, 'US-CA-02', 2);
INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-06-01', '2023-12-31', 'Active', 100000.00, 10, 5, 'CLOUD-001');
INSERT INTO projects VALUES (102, 'Brand Refresh', '2023-09-01', '2024-03-01', 'Planning', 50000.00, 20, 3, 'MARK-001');
INSERT INTO project_milestones VALUES (1, 101, 'Phase 1 Complete', '2023-08-01', TRUE);
INSERT INTO project_members VALUES (1, 101, 1, 'Lead Developer', 40, '2023-06-01');
INSERT INTO project_tasks VALUES (1, 101, 1, 'Setup DB', 'Initialize Postgres clusters', 1, 5, 4, 1, 'Verified');

COMMENT ON TABLE employees IS 'Corporate employee directory';
COMMENT ON TABLE projects IS 'Active and historical projects';
COMMENT ON COLUMN employees.salary IS 'Annual gross salary';
COMMENT ON COLUMN projects.budget_allocated IS 'Total project fund';

REVOKE ALL ON company_departments FROM app_user;
GRANT SELECT ON company_departments TO app_user;

CREATE TABLE audit_log_temp (log_id INT PRIMARY KEY, activity TEXT, user_performed VARCHAR(100));
DROP TABLE audit_log_temp;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Builder', 'bob@corp.com', '2022-05-05', 60000.00);
UPDATE employees SET salary = 85000.00 WHERE employee_id = 1;
DELETE FROM project_tasks WHERE task_id = 999;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN urgency_level INT;
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN category_id INT;
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE company_departments ADD COLUMN is_global BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN description TEXT;