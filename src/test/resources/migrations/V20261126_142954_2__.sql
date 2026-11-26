DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at DATE
);

CREATE USER report_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_manager;
GRANT SELECT ON employees TO report_manager;
GRANT SELECT ON projects TO report_manager;
GRANT SELECT ON tasks TO report_manager;
GRANT SELECT ON task_comments TO report_manager;
GRANT SELECT ON project_assignments TO report_manager;

GRANT SELECT, INSERT, UPDATE ON tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN;

INSERT INTO departments (department_id, name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'LOC01');
INSERT INTO departments (department_id, name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'LOC02');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2);
INSERT INTO projects (project_id, title, department_id, status) VALUES (10, 'Migration Alpha', 1, 'IN_PROGRESS');
INSERT INTO tasks (task_id, project_id, task_name) VALUES (1001, 10, 'Schema design');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (500, 1001, 'Review completed');
INSERT INTO project_assignments (assignment_id, project_id, employee_id) VALUES (9001, 10, 101);

COMMENT ON TABLE departments IS 'Stores organizational hierarchy information';
COMMENT ON TABLE employees IS 'Contains personal and professional data for staff';
COMMENT ON TABLE projects IS 'Tracks lifecycle of company projects';
COMMENT ON TABLE tasks IS 'Individual work items assigned to specific employees';
COMMENT ON TABLE task_comments IS 'Audit trail for task interactions';
COMMENT ON TABLE project_assignments IS 'Mapping of personnel to project initiatives';

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_proj ON tasks(project_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_employee ON tasks(assigned_employee_id);
CREATE INDEX idx_projects_dept ON projects(department_id);