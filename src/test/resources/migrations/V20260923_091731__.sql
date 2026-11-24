DROP TABLE IF EXISTS migration_audit_log;
DROP TABLE IF EXISTS employee_performance_summary;
DROP TABLE IF EXISTS project_metrics_summary;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    cost_center VARCHAR(50) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INTEGER,
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'Planning',
    manager_id INTEGER REFERENCES employees(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'Medium',
    status VARCHAR(50) NOT NULL DEFAULT 'To Do',
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    due_date DATE,
    assignee_id INTEGER REFERENCES employees(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id) ON DELETE CASCADE,
    author_id INTEGER REFERENCES employees(id) ON DELETE CASCADE,
    comment_text TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(id) ON DELETE CASCADE,
    role VARCHAR(100) NOT NULL,
    allocated_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_metrics_summary (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    total_tasks INTEGER,
    completed_tasks INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    variance NUMERIC(10, 2),
    efficiency_ratio NUMERIC(10, 4),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance_summary (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    department_name VARCHAR(150),
    assigned_projects_count INTEGER,
    completed_tasks_count INTEGER,
    pending_tasks_count INTEGER,
    total_estimated_hours NUMERIC(12, 2),
    total_actual_hours NUMERIC(12, 2),
    efficiency_index NUMERIC(10, 4),
    performance_status VARCHAR(100),
    last_evaluated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_audit_log (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    description TEXT,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assignee ON tasks(assignee_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);

INSERT INTO departments (name, cost_center, budget, is_active) VALUES
('Engineering', 'CC-ENG-01', 1250000.00, TRUE),
('Product Management', 'CC-PROD-02', 450000.00, TRUE),
('Marketing', 'CC-MKT-03', 350000.00, TRUE),
('Human Resources', 'CC-HR-04', 150000.00, TRUE),
('Quality Assurance', 'CC-QA-05', 300000.00, TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_rating, notes) VALUES
((SELECT id FROM departments WHERE cost_center = 'CC-ENG-01'), 'Alice', 'Smith', 'alice.smith@company.com', '2021-03-15', 115000.00, 5, 'Lead developer with outstanding performance on core systems'),
((SELECT id FROM departments WHERE cost_center = 'CC-ENG-01'), 'Bob', 'Jones', 'bob.jones@company.com', '2022-06-01', 95000.00, 4, 'Senior front-end developer, specialist in modern JS frameworks'),
((SELECT id FROM departments WHERE cost_center = 'CC-PROD-02'), 'Charlie', 'Brown', 'charlie.brown@company.com', '2020-01-10', 105000.00, 4, 'Product manager for core cloud platform'),
((SELECT id FROM departments WHERE cost_center = 'CC-MKT-03'), 'Diana', 'Prince', 'diana.prince@company.com', '2023-02-11', 80000.00, 3, 'Marketing specialist focused on digital and social media campaigns'),
((SELECT id FROM departments WHERE cost_center = 'CC-QA-05'), 'Evan', 'Wright', 'evan.wright@company.com', '2021-11-01', 85000.00, 4, 'Automation test engineer lead'),
((SELECT id FROM departments WHERE cost_center = 'CC-HR-04'), 'Fiona', 'Gallagher', 'fiona.gallagher@company.com', '2019-05-20', 75000.00, 5, 'HR Director managing recruitment and employee relations');

INSERT INTO projects (name, description, budget, start_date, end_date, status, manager_id) VALUES
('Cloud Migration Phase 2', 'Migration of legacy on-premise billing system to AWS cloud infrastructure.', 500000.00, '2023-09-01', '2024-06-30', 'In Progress', (SELECT id FROM employees WHERE email = 'charlie.brown@company.com')),
('Corporate Website Redesign', 'Revamp of external corporate presence using modern jamstack technologies.', 75000.00, '2024-01-15', '2024-04-30', 'Planning', (SELECT id FROM employees WHERE email = 'diana.prince@company.com')),
('Automated Testing Framework', 'Implementation of a unified playwright test suite across all user interfaces.', 120000.00, '2023-11-01', '2024-05-15', 'In Progress', (SELECT id FROM employees WHERE email = 'evan.wright@company.com'));

INSERT INTO tasks (project_id, title, description, priority, status, estimated_hours, actual_hours, due_date, assignee_id) VALUES
(
    (SELECT id FROM projects WHERE name = 'Cloud Migration Phase 2'),
    'Setup AWS Landing Zone',
    'Configure VPCs, Subnets, IAM roles, and basic organizational security baselines in AWS.',
    'High',
    'Completed',
    80.00,
    75.50,
    '2023-10-15',
    (SELECT id FROM employees WHERE email = 'alice.smith@company.com')
),
(
    (SELECT id FROM projects WHERE name = 'Cloud Migration Phase 2'),
    'Database Schema Migration',
    'Convert Oracle relational tables to PostgreSQL compatible relational structures.',
    'High',
    'To Do',
    120.00,
    0.00,
    '2023-12-15',
    (SELECT id FROM employees WHERE email = 'bob.jones@company.com')
),
(
    (SELECT id FROM projects WHERE name = 'Corporate Website Redesign'),
    'Figma Design Review',
    'Finalize and sign off UI/UX mockups designed by the design agency.',
    'Medium',
    'Completed',
    30.00,
    28.00,
    '2024-02-15',
    (SELECT id FROM employees WHERE email = 'diana.prince@company.com')
),
(
    (SELECT id FROM projects WHERE name = 'Automated Testing Framework'),
    'CI/CD Pipeline Integration',
    'Integrate playwright suites into GitHub Actions pipeline.',
    'High',
    'In Progress',
    40.00,
    15.00,
    '2023-12-01',
    (SELECT id FROM employees WHERE email = 'evan.wright@company.com')
);

INSERT INTO task_comments (task_id, author_id, comment_text, is_internal) VALUES
(
    (SELECT id FROM tasks WHERE title = 'Setup AWS Landing Zone'),
    (SELECT id FROM employees WHERE email = 'alice.smith@company.com'),
    'Completed setting up subnets across three availability zones. Route tables have been verified.',
    FALSE
),
(
    (SELECT id FROM tasks WHERE title = 'Setup AWS Landing Zone'),
    (SELECT id FROM employees WHERE email = 'charlie.brown@company.com'),
    'Excellent progress. Please ensure budget alerts are enabled on this AWS account.',
    TRUE
);

INSERT INTO project_assignments (project_id, employee_id, role, allocated_percentage) VALUES
(
    (SELECT id FROM projects WHERE name = 'Cloud Migration Phase 2'),
    (SELECT id FROM employees WHERE email = 'alice.smith@company.com'),
    'Lead Infrastructure Architect',
    80.00
),
(
    (SELECT id FROM projects WHERE name = 'Cloud Migration Phase 2'),
    (SELECT id FROM employees WHERE email = 'bob.jones@company.com'),
    'Database Developer',
    50.00
),
(
    (SELECT id FROM projects WHERE name = 'Cloud Migration Phase 2'),
    (SELECT id FROM employees WHERE email = 'charlie.brown@company.com'),
    'Project Owner',
    100.00
),
(
    (SELECT id FROM projects WHERE name = 'Corporate Website Redesign'),
    (SELECT id FROM employees WHERE email = 'diana.prince@company.com'),
    'Campaign Lead',
    100.00
);

INSERT INTO project_metrics_summary (project_id, project_name, total_tasks, completed_tasks, estimated_hours, actual_hours, variance, efficiency_ratio)
SELECT 
    p.id AS project_id,
    p.name AS project_name,
    COALESCE(COUNT(t.id), 0) AS total_tasks,
    COALESCE(SUM(CASE WHEN t.status IN ('Completed', 'Done') THEN 1 ELSE 0 END), 0) AS completed_tasks,
    COALESCE(SUM(t.estimated_hours), 0.00) AS estimated_hours,
    COALESCE(SUM(t.actual_hours), 0.00) AS actual_hours,
    COALESCE(SUM(t.estimated_hours), 0.00) - COALESCE(SUM(t.actual_hours), 0.00) AS variance,
    CASE 
        WHEN COALESCE(SUM(t.actual_hours), 0.00) = 0.00 THEN 1.0000
        ELSE ROUND(COALESCE(SUM(t.estimated_hours), 0.00) / COALESCE(SUM(t.actual_hours), 0.00), 4)
    END AS efficiency_ratio
FROM projects p
LEFT JOIN tasks t ON p.id = t.project_id
GROUP BY p.id, p.name;

INSERT INTO employee_performance_summary (
    employee_id,
    full_name,
    department_name,
    assigned_projects_count,
    completed_tasks_count,
    pending_tasks_count,
    total_estimated_hours,
    total_actual_hours,
    efficiency_index,
    performance_status
)
WITH employee_project_stats AS (
    SELECT 
        pa.employee_id,
        COUNT(DISTINCT pa.project_id) AS proj_count
    FROM project_assignments pa
    GROUP BY pa.employee_id
),
employee_task_stats AS (
    SELECT 
        t.assignee_id,
        SUM(CASE WHEN t.status IN ('Done', 'Completed', 'Closed') THEN 1 ELSE 0 END) AS completed_count,
        SUM(CASE WHEN t.status NOT IN ('Done', 'Completed', 'Closed') THEN 1 ELSE 0 END) AS pending_count,
        COALESCE(SUM(t.estimated_hours), 0.00) AS est_hours,
        COALESCE(SUM(t.actual_hours), 0.00) AS act_hours
    FROM tasks t
    GROUP BY t.assignee_id
)
SELECT 
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department_name,
    COALESCE(eps.proj_count, 0) AS assigned_projects_count,
    COALESCE(ets.completed_count, 0) AS completed_tasks_count,
    COALESCE(ets.pending_count, 0) AS pending_tasks_count,
    COALESCE(ets.est_hours, 0.00) AS total_estimated_hours,
    COALESCE(ets.act_hours, 0.00) AS total_actual_hours,
    CASE 
        WHEN COALESCE(ets.act_hours, 0.00) = 0.00 THEN 1.0000
        ELSE ROUND(COALESCE(ets.est_hours, 0.00) / COALESCE(ets.act_hours, 0.00), 4)
    END AS efficiency_index,
    CASE 
        WHEN e.performance_rating = 5 AND COALESCE(ets.completed_count, 0) >= 1 THEN 'Outstanding Contributor'
        WHEN e.performance_rating >= 4 AND COALESCE(ets.completed_count, 0) >= 1 THEN 'Highly Effective'
        WHEN e.performance_rating >= 3 THEN 'Consistent Performer'
        ELSE 'Needs Improvement or Under Review'
    END AS performance_status
FROM employees e
JOIN departments d ON e.department_id = d.id
LEFT JOIN employee_project_stats eps ON e.id = eps.employee_id
LEFT JOIN employee_task_stats ets ON e.id = ets.assignee_id;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;

UPDATE employees
SET notes = notes || ' [Security Verified: Profile schema updated with middle_name column.]'
WHERE performance_rating >= 4;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metrics_summary TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_performance_summary TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE migration_audit_log TO migration_admin;

GRANT SELECT ON TABLE departments TO migration_readonly;
GRANT SELECT ON TABLE employees TO migration_readonly;
GRANT SELECT ON TABLE projects TO migration_readonly;
GRANT SELECT ON TABLE tasks TO migration_readonly;
GRANT SELECT ON TABLE task_comments TO migration_readonly;
GRANT SELECT ON TABLE project_assignments TO migration_readonly;
GRANT SELECT ON TABLE project_metrics_summary TO migration_readonly;
GRANT SELECT ON TABLE employee_performance_summary TO migration_readonly;
GRANT SELECT ON TABLE migration_audit_log TO migration_readonly;

INSERT INTO migration_audit_log (event_name, description) VALUES 
('INIT_MIGRATION', 'Started execution of schema migration v2.4.0.'),
('CREATE_TABLES', 'Successfully created departments, employees, projects, tasks, task_comments, project_assignments, project_metrics_summary, and employee_performance_summary.'),
('SEED_DATA', 'Successfully populated initial seed data and generated performance summaries via complex analytical aggregation.'),
('ALTER_SCHEMA', 'Added middle_name column to employees table for improved data coverage.'),
('SET_PERMISSIONS', 'Revoked default public privileges and established custom RBAC configuration for migration_admin and migration_readonly.');