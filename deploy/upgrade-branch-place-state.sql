-- Upgrade an existing invutility database for the branch's place and GST state code (synced from INV).
-- Run once on the server's database before deploying this version. The next branch sync (daily 06:00) fills them.
-- A new database gets these columns from invutility-create.sql.
ALTER TABLE branch
  ADD COLUMN branch_place VARCHAR(60) DEFAULT NULL AFTER link_yn,
  ADD COLUMN state_code   VARCHAR(2)  DEFAULT NULL AFTER branch_place;
