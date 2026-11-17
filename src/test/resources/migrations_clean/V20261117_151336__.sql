DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_1;
DROP USER IF EXISTS service_user_2;

CREATE USER service_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_1;

GRANT SELECT ON departments TO service_user_2;
GRANT SELECT ON employees TO service_user_2;
GRANT SELECT ON projects TO service_user_2;
GRANT SELECT ON project_members TO service_user_2;
GRANT SELECT ON project_tasks TO service_user_2;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 60000.00);

INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Cloud Migration', 'In Progress', 1, 1);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Employee Portal', 'Planned', 2, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Backend Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, description) VALUES (1, 1, 'Design DB Schema', 'Review and finalize schema');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description) VALUES (1, 2, 'API Implementation', 'Build core endpoints');

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

COMMENT ON TABLE departments IS 'Stores information about organizational units';
COMMENT ON COLUMN departments.budget IS 'Annual budget in USD';
COMMENT ON TABLE employees IS 'Stores personal details of all personnel';
COMMENT ON COLUMN employees.salary IS 'Current annual base salary';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE project_tasks SET is_completed = TRUE, completion_date = CURRENT_TIMESTAMP WHERE task_id = 1;

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_members;
VACUUM ANALYZE project_tasks;