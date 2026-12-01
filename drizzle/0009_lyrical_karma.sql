ALTER TABLE `job_scores` ADD `llm_deep` integer;--> statement-breakpoint
-- Backfill from this machine's history: the fast pass only ever ran gemma4:26b-a4b-it-qat without
-- thinking, so every other verdict came from a deep pass.
UPDATE `job_scores` SET `llm_deep` = 1 WHERE `llm_score` IS NOT NULL AND (`llm_think` = 'on' OR `llm_model` <> 'gemma4:26b-a4b-it-qat');
