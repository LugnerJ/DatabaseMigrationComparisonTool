DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE db_user_alpha WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE db_user_beta WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_alpha;
GRANT employee_role TO db_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    code CHAR(5)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE department_budgets (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2),
    last_review_date DATE,
    approval_status TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    budget_limit NUMERIC(15, 2),
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES project_assignments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_assignments(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending',
    complexity_score INTEGER,
    completion_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
GRANT SELECT ON employee_projects TO employee_role;
GRANT SELECT, UPDATE(completion_percentage, status) ON project_tasks TO employee_role;

INSERT INTO departments (name, location, code) VALUES ('Engineering', 'New York', 'ENG01');
INSERT INTO departments (name, location, code) VALUES ('Human Resources', 'London', 'HR001');
INSERT INTO departments (name, location, code) VALUES ('Marketing', 'Berlin', 'MKT01');
INSERT INTO departments (name, location, code) VALUES ('Finance', 'Tokyo', 'FIN01');
INSERT INTO departments (name, location, code) VALUES ('Operations', 'Paris', 'OPS01');

INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 60000.00, 2, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', 75000.00, 3, 'Analyst');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Charlie', 'Black', 'charlie.b@corp.com', 95000.00, 4, 'Accountant');

INSERT INTO project_assignments (project_name, priority_level, owner_id, budget_limit) VALUES ('Cloud Migration', 1, 2, 50000.00);
INSERT INTO project_assignments (project_name, priority_level, owner_id, budget_limit) VALUES ('HR Portal Update', 2, 3, 20000.00);
INSERT INTO project_assignments (project_name, priority_level, owner_id, budget_limit) VALUES ('Q4 Marketing', 3, 4, 30000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (1, 'Refactor Database', 1, 'in-progress', 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (1, 'Setup CI/CD', 2, 'pending', 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (2, 'Review Employee Records', 3, 'completed', 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (3, 'Design Banners', 4, 'in-progress', 20);

ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_ext TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE department_budgets ADD COLUMN audit_notes TEXT;

UPDATE employees SET seniority_years = 5 WHERE first_name = 'John';
UPDATE employees SET seniority_years = 8 WHERE first_name = 'Jane';
UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE departments SET internal_phone_ext = '1001' WHERE name = 'Engineering';
UPDATE project_tasks SET priority_weight = 5 WHERE status = 'in-progress';

INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, approval_status) VALUES (1, 2024, 100000.00, 45000.00, 'Approved');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, approval_status) VALUES (2, 2024, 50000.00, 12000.00, 'Approved');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, approval_status) VALUES (3, 2024, 75000.00, 30000.00, 'Pending');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, approval_status) VALUES (4, 2024, 120000.00, 50000.00, 'Approved');
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, approval_status) VALUES (5, 2024, 40000.00, 5000.00, 'Approved');

INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (1, 1, 'Backend Dev', FALSE);
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (2, 1, 'System Architect', TRUE);
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (3, 2, 'Coordinator', TRUE);
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (4, 3, 'Content Creator', TRUE);

ALTER TABLE employees RENAME COLUMN job_title TO employee_role_title;
ALTER TABLE department_budgets RENAME COLUMN fiscal_year TO report_year;

INSERT INTO departments (name, location, code) VALUES ('Legal', 'Zurich', 'LEG01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, employee_role_title) VALUES ('Robert', 'Green', 'robert.g@corp.com', 110000.00, 6, 'Counsel');
INSERT INTO project_assignments (project_name, priority_level, owner_id, budget_limit) VALUES ('Contract Review', 1, 5, 10000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (4, 'Draft NDA', 5, 'pending', 0);

UPDATE employees SET office_building = 'Building B' WHERE department_id = 6;
UPDATE project_tasks SET priority_weight = 10 WHERE task_name = 'Draft NDA';
UPDATE project_assignments SET is_locked = TRUE WHERE project_name = 'Cloud Migration';
UPDATE department_budgets SET audit_notes = 'Review completed on time' WHERE report_year = 2024 AND department_id = 1;
UPDATE department_budgets SET audit_notes = 'Ongoing monitor' WHERE report_year = 2024 AND department_id = 3;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';

INSERT INTO employees (first_name, last_name, email, salary, department_id, employee_role_title) VALUES ('Sarah', 'Blue', 'sarah.b@corp.com', 65000.00, 2, 'HR Admin');
INSERT INTO employees (first_name, last_name, email, salary, department_id, employee_role_title) VALUES ('Mike', 'Red', 'mike.r@corp.com', 72000.00, 3, 'Copywriter');
INSERT INTO employees (first_name, last_name, email, salary, department_id, employee_role_title) VALUES ('Lisa', 'Yellow', 'lisa.y@corp.com', 88000.00, 4, 'Auditor');

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (2, 'Onboarding New Hires', 6, 'pending', 0);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (3, 'Newsletter Draft', 7, 'in-progress', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage) VALUES (4, 'Tax Compliance Check', 8, 'pending', 0);

UPDATE employees SET seniority_years = 2 WHERE first_name = 'Sarah';
UPDATE employees SET seniority_years = 3 WHERE first_name = 'Mike';
UPDATE employees SET seniority_years = 4 WHERE first_name = 'Lisa';

INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (6, 2, 'Admin Assistant', FALSE);
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (7, 3, 'Writer', FALSE);
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (8, 4, 'Auditor', FALSE);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN category TEXT DEFAULT 'General';
ALTER TABLE department_budgets ADD COLUMN region_code TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE departments SET active_flag = TRUE WHERE id > 0;
UPDATE project_assignments SET category = 'IT' WHERE project_name = 'Cloud Migration';
UPDATE department_budgets SET region_code = 'EMEA' WHERE department_id IN (2, 3);
UPDATE department_budgets SET region_code = 'APAC' WHERE department_id IN (4);
UPDATE project_tasks SET notes = 'Critical path item' WHERE task_name = 'Refactor Database';
UPDATE project_tasks SET notes = 'Routine documentation' WHERE task_name = 'Draft NDA';

INSERT INTO employees (first_name, last_name, email, salary, department_id, employee_role_title) VALUES ('System', 'Admin', 'admin@corp.com', 0.00, 1, 'System');
INSERT INTO project_assignments (project_name, priority_level, owner_id, budget_limit, category) VALUES ('Audit 2024', 2, 9, 5000.00, 'Compliance');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage, notes) VALUES (5, 'Prepare Reports', 9, 'new', 0, 'Annual audit preparation');

ALTER TABLE employees ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN active_flag SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN notes SET DEFAULT 'None';

UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE id > 0;
UPDATE project_tasks SET notes = 'Urgent' WHERE completion_percentage < 10;
UPDATE project_assignments SET category = 'Operations' WHERE project_name = 'HR Portal Update';
UPDATE project_assignments SET category = 'Marketing' WHERE project_name = 'Q4 Marketing';
UPDATE departments SET internal_phone_ext = '1002' WHERE name = 'Human Resources';
UPDATE departments SET internal_phone_ext = '1003' WHERE name = 'Marketing';
UPDATE departments SET internal_phone_ext = '1004' WHERE name = 'Finance';
UPDATE departments SET internal_phone_ext = '1005' WHERE name = 'Operations';
UPDATE departments SET internal_phone_ext = '1006' WHERE name = 'Legal';

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, completion_percentage, notes) VALUES (5, 'Cross Check Files', 5, 'new', 0, 'Verify all digital receipts');
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (9, 5, 'Auditor', TRUE);
INSERT INTO employee_projects (employee_id, project_id, role_description, is_lead) VALUES (5, 5, 'Support', FALSE)