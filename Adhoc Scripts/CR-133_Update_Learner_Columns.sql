
--CR-133 Update deceased flags----------
UPDATE learner SET deceased_flag = 'N', last_updated_on = sysdate, last_updated_by = 'ILA500'
WHERE deceased_flag IS NULL;
COMMIT;

--Set default to 'N'
ALTER TABLE learner MODIFY deceased_flag DEFAULT 'N';
ALTER TABLE learner MODIFY deceased_flag NOT NULL;
COMMIT;

