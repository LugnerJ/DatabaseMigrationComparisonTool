-- Reproducer for state_mismatch__tabledata__value_diff__int2__e56a8dfe
-- Signature: STATE_MISMATCH|tableData|VALUE_DIFF|int2
-- Reduced from V20261126_123349__.sql: 62 -> 6 statements mechanically, then refined with LLM to 5 statements, 44 oracle runs, 20 LLM calls (0 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_title VARCHAR(255),
    priority SMALLINT,
    estimated_hours INTEGER
);

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) VALUES (1, 101, 'Refactor Auth', 1, 40);

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) VALUES (1, 102, 'Implement API', 2, 80);

UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE priority < 2;

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority, estimated_hours) SELECT 1, 101, 'Task Copy ' || task_id, priority, estimated_hours FROM project_tasks WHERE project_id = 1;
