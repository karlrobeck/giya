-- Drop requirements table and indexes
DROP INDEX IF EXISTS idx_requirements_project_priority;
DROP INDEX IF EXISTS idx_requirements_priority;
DROP INDEX IF EXISTS idx_requirements_type;
DROP INDEX IF EXISTS idx_requirements_project_code;
DROP TABLE IF EXISTS requirements;
