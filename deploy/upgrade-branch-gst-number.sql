-- Upgrade an existing invutility database for the branch's GST number (synced from INV).
-- Run once on the server's database before deploying this version (after upgrade-branch-place-state.sql).
-- A new database gets this column from invutility-create.sql.
ALTER TABLE branch
  ADD COLUMN gst_number VARCHAR(15) DEFAULT NULL AFTER state_code;
