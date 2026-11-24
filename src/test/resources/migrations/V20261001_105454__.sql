DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profile;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    domain VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_org_name CHECK (
        length(TRIM(name)) >= 3 AND 
        length(TRIM(name)) <= 255
    ),
    CONSTRAINT chk_org_domain CHECK (
        domain LIKE '%.%' AND 
        length(TRIM(domain)) >= 4
    )
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    organization_id INT NOT NULL REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_dept_name CHECK (
        length(TRIM(name)) >= 3
    ),
    CONSTRAINT chk_dept_code CHECK (
        length(TRIM(code)) >= 2 AND 
        code = UPPER(TRIM(code))
    ),
    CONSTRAINT chk_dept_budget CHECK (
        budget >= 0.00 AND 
        budget <= 100000000.00
    )
);

CREATE TABLE users_profile (
    id SERIAL PRIMARY KEY,
    organization_id INT NOT NULL REFERENCES organizations(id),
    department_id INT REFERENCES departments(id),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,
    role VARCHAR(50) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_username_len CHECK (
        length(TRIM(username)) >= 4 AND 
        length(TRIM(username)) <= 100
    ),
    CONSTRAINT chk_email_format CHECK (
        email ~ '^[^@]+@[^@]+\.[^@]+$'
    ),
    CONSTRAINT chk_role_val CHECK (
        role IN (
            'Director of Engineering', 
            'Senior Researcher', 
            'Lead Architect', 
            'Staff Developer', 
            'Intern'
        )
    )
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_proj_name CHECK (
        length(TRIM(name)) >= 3
    ),
    CONSTRAINT chk_proj_status CHECK (
        status IN (
            'planned', 
            'active', 
            'on_hold', 
            'completed', 
            'cancelled'
        )
    ),
    CONSTRAINT chk_proj_dates CHECK (
        end_date IS NULL OR 
        end_date >= start_date
    )
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT NOT NULL DEFAULT 5,
    status VARCHAR(50) NOT NULL,
    due_date TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_task_title CHECK (
        length(TRIM(title)) >= 3
    ),
    CONSTRAINT chk_task_priority CHECK (
        priority >= 1 AND 
        priority <= 10
    ),
    CONSTRAINT chk_task_status CHECK (
        status IN (
            'backlog', 
            'todo', 
            'in_progress', 
            'review', 
            'done'
        )
    )
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    user_id INT NOT NULL REFERENCES users_profile(id) ON DELETE CASCADE,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_task_user UNIQUE (task_id, user_id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users_profile(id) ON DELETE CASCADE,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id INT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_audit_action CHECK (
        length(TRIM(action)) >= 3
    )
);

INSERT INTO organizations (name, domain, created_at, updated_at, is_active)
VALUES (
    'Enterprise Solutions Group',
    LOWER(REPLACE('Enterprise Solutions Group', ' ', '')) || '.com',
    CURRENT_TIMESTAMP - INTERVAL '730 days',
    CURRENT_TIMESTAMP - INTERVAL '365 days',
    TRUE
);

INSERT INTO organizations (name, domain, created_at, updated_at, is_active)
VALUES (
    'Innovative Dynamics Corp',
    LOWER(REPLACE('Innovative Dynamics Corp', ' ', '')) || '.io',
    CURRENT_TIMESTAMP - INTERVAL '360 days',
    CURRENT_TIMESTAMP - INTERVAL '120 days',
    TRUE
);

INSERT INTO departments (organization_id, name, code, budget, created_at)
SELECT 
    id,
    'Research and Development',
    'RD',
    CASE 
        WHEN name LIKE 'Enterprise%' THEN 750000.00 * 1.5
        ELSE 500000.00
    END,
    CURRENT_TIMESTAMP - INTERVAL '180 days'
FROM organizations
WHERE name = 'Enterprise Solutions Group';

INSERT INTO departments (organization_id, name, code, budget, created_at)
SELECT 
    id,
    'Global Operations',
    'OPS',
    CASE 
        WHEN name LIKE 'Enterprise%' THEN 1200000.00
        ELSE 400000.00
    END,
    CURRENT_TIMESTAMP - INTERVAL '150 days'
FROM organizations
WHERE name = 'Enterprise Solutions Group';

INSERT INTO departments (organization_id, name, code, budget, created_at)
SELECT 
    id,
    'Core Engineering',
    'ENG',
    CASE 
        WHEN name LIKE 'Innovative%' THEN 950000.00
        ELSE 300000.00
    END,
    CURRENT_TIMESTAMP - INTERVAL '100 days'
FROM organizations
WHERE name = 'Innovative Dynamics Corp';

INSERT INTO users_profile (organization_id, department_id, username, email, password_hash, role, bio, created_at, updated_at)
SELECT 
    org.id,
    dept.id,
    'alice_smith',
    'alice.smith@' || org.domain,
    MD5('alice_secure_password_salt_123'),
    'Director of Engineering',
    'Overseeing major core platforms, architecture designs, and high performance computing pipelines for enterprise setups.',
    CURRENT_TIMESTAMP - INTERVAL '120 days',
    CURRENT_TIMESTAMP - INTERVAL '10 days'
FROM organizations org
JOIN departments dept ON dept.organization_id = org.id
WHERE org.name = 'Enterprise Solutions Group' AND dept.code = 'OPS';

INSERT INTO users_profile (organization_id, department_id, username, email, password_hash, role, bio, created_at, updated_at)
SELECT 
    org.id,
    dept.id,
    'bob_jones',
    'bob.jones@' || org.domain,
    MD5('bob_secure_password_salt_456'),
    'Senior Researcher',
    'Specialist in quantum-inspired algorithms and deep heuristic optimization frameworks.',
    CURRENT_TIMESTAMP - INTERVAL '90 days',
    CURRENT_TIMESTAMP - INTERVAL '2 days'
FROM organizations org
JOIN departments dept ON dept.organization_id = org.id
WHERE org.name = 'Enterprise Solutions Group' AND dept.code = 'RD';

INSERT INTO users_profile (organization_id, department_id, username, email, password_hash, role, bio, created_at, updated_at)
SELECT 
    org.id,
    dept.id,
    'charlie_brown',
    'charlie.brown@' || org.domain,
    MD5('charlie_secure_password_salt_789'),
    'Lead Architect',
    'Architecting high throughput event streaming infrastructures and distributed consensus services.',
    CURRENT_TIMESTAMP - INTERVAL '60 days',
    CURRENT_TIMESTAMP - INTERVAL '1 days'
FROM organizations org
JOIN departments dept ON dept.organization_id = org.id
WHERE org.name = 'Innovative Dynamics Corp' AND dept.code = 'ENG';

INSERT INTO projects (department_id, name, description, status, start_date, end_date, created_at)
SELECT 
    id,
    'Project Apollo',
    'Migration of legacy core architecture to distributed event-driven mesh topology.',
    'active',
    (CURRENT_DATE - INTERVAL '60 days')::DATE,
    (CURRENT_DATE + INTERVAL '120 days')::DATE,
    CURRENT_TIMESTAMP - INTERVAL '65 days'
FROM departments
WHERE code = 'OPS';

INSERT INTO projects (department_id, name, description, status, start_date, end_date, created_at)
SELECT 
    id,
    'Project Quantum Sieve',
    'R&D on hyperparameter heuristic searching over multi-tenant architectures.',
    'planned',
    (CURRENT_DATE + INTERVAL '10 days')::DATE,
    (CURRENT_DATE + INTERVAL '300 days')::DATE,
    CURRENT_TIMESTAMP - INTERVAL '10 days'
FROM departments
WHERE code = 'RD';

INSERT INTO projects (department_id, name, description, status, start_date, end_date, created_at)
SELECT 
    id,
    'Project Nebula',
    'High efficiency data synchronization module using zero-copy networking principles.',
    'active',
    (CURRENT_DATE - INTERVAL '30 days')::DATE,
    NULL,
    CURRENT_TIMESTAMP - INTERVAL '35 days'
FROM departments
WHERE code = 'ENG';

INSERT INTO tasks (project_id, title, description, priority, status, due_date, created_at)
SELECT 
    id,
    'Design Schema Topology',
    'Formulate structural ERD diagram and validate relational checks on all primary entities.',
    8,
    'done',
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    CURRENT_TIMESTAMP - INTERVAL '40 days'
FROM projects
WHERE name = 'Project Apollo';

INSERT INTO tasks (project_id, title, description, priority, status, due_date, created_at)
SELECT 
    id,
    'Establish Message Broker Brokerage',
    'Configure isolated streaming channels and test throughput over clustered instances.',
    9,
    'in_progress',
    CURRENT_TIMESTAMP + INTERVAL '15 days',
    CURRENT_TIMESTAMP - INTERVAL '30 days'
FROM projects
WHERE name = 'Project Apollo';

INSERT INTO tasks (project_id, title, description, priority, status, due_date, created_at)
SELECT 
    id,
    'Formulate Math Base',
    'Write the complete algorithmic spec for heuristic heuristics inside high dimensional vectors.',
    5,
    'todo',
    CURRENT_TIMESTAMP + INTERVAL '90 days',
    CURRENT_TIMESTAMP - INTERVAL '5 days'
FROM projects
WHERE name = 'Project Quantum Sieve';

INSERT INTO tasks (project_id, title, description, priority, status, due_date, created_at)
SELECT 
    id,
    'Implement Zero-Copy Ring Buffers',
    'Develop high performance circular byte arrays bypassing unnecessary context switching.',
    10,
    'in_progress',
    CURRENT_TIMESTAMP + INTERVAL '5 days',
    CURRENT_TIMESTAMP - INTERVAL '25 days'
FROM projects
WHERE name = 'Project Nebula';

INSERT INTO task_assignments (task_id, user_id, assigned_at)
SELECT 
    t.id,
    u.id,
    CURRENT_TIMESTAMP - INTERVAL '35 days'
FROM tasks t
CROSS JOIN users_profile u
WHERE t.title = 'Design Schema Topology' AND u.username = 'alice_smith';

INSERT INTO task_assignments (task_id, user_id, assigned_at)
SELECT 
    t.id,
    u.id,
    CURRENT_TIMESTAMP - INTERVAL '25 days'
FROM tasks t
CROSS JOIN users_profile u
WHERE t.title = 'Establish Message Broker Brokerage' AND u.username = 'alice_smith';

INSERT INTO task_assignments (task_id, user_id, assigned_at)
SELECT 
    t.id,
    u.id,
    CURRENT_TIMESTAMP - INTERVAL '4 days'
FROM tasks t
CROSS JOIN users_profile u
WHERE t.title = 'Formulate Math Base' AND u.username = 'bob_jones';

INSERT INTO task_assignments (task_id, user_id, assigned_at)
SELECT 
    t.id,
    u.id,
    CURRENT_TIMESTAMP - INTERVAL '20 days'
FROM tasks t
CROSS JOIN users_profile u
WHERE t.title = 'Implement Zero-Copy Ring Buffers' AND u.username = 'charlie_brown';

INSERT INTO audit_logs (user_id, action, entity_type, entity_id, old_values, new_values, created_at)
SELECT 
    u.id,
    'CREATE_TASK',
    'tasks',
    t.id,
    'NULL',
    '{"title": "' || t.title || '", "priority": ' || t.priority || '}',
    CURRENT_TIMESTAMP - INTERVAL '25 days'
FROM users_profile u
CROSS JOIN tasks t
WHERE u.username = 'alice_smith' AND t.title = 'Establish Message Broker Brokerage';

INSERT INTO audit_logs (user_id, action, entity_type, entity_id, old_values, new_values, created_at)
SELECT 
    u.id,
    'ASSIGN_TASK',
    'task_assignments',
    ta.id,
    'NULL',
    '{"assigned_to": "' || u.username || '", "task_id": ' || ta.task_id || '}',
    CURRENT_TIMESTAMP - INTERVAL '20 days'
FROM users_profile u
JOIN task_assignments ta ON ta.user_id = u.id
WHERE u.username = 'charlie_brown';

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO migration_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_viewer;