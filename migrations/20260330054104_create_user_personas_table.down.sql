-- Drop user_personas table and indexes
DROP INDEX IF EXISTS idx_user_personas_project_deleted;
DROP INDEX IF EXISTS idx_user_personas_role;
DROP INDEX IF EXISTS idx_user_personas_project_code;
DROP TABLE IF EXISTS user_personas;
