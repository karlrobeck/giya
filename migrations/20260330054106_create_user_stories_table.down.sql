-- Drop user_stories table and indexes
DROP INDEX IF EXISTS idx_user_stories_scenario_status;
DROP INDEX IF EXISTS idx_user_stories_project_status;
DROP INDEX IF EXISTS idx_user_stories_status;
DROP INDEX IF EXISTS idx_user_stories_requirement_code;
DROP INDEX IF EXISTS idx_user_stories_scenario_code;
DROP INDEX IF EXISTS idx_user_stories_project_code;
DROP TABLE IF EXISTS user_stories;
