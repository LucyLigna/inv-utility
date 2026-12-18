-- Upgrade an existing invutility database for branch wise close of a trip sheet.
-- Run once on the server's database before deploying this version. A new database gets this table from
-- invutility-create.sql.
-- A row = the branch is closed on that sheet: Branch Wise Bill Marking no longer offers the sheet for the branch's
-- bills and can't take its bills off. Reopening deletes the row.
CREATE TABLE IF NOT EXISTS trip_sheet_branch_close (
  ts_code      INT        NOT NULL,
  company_code VARCHAR(3) NOT NULL,
  ba_code      CHAR(4)    NOT NULL,
  closed_at    DATETIME   NOT NULL,
  closed_by    INT        DEFAULT NULL, -- user_code
  PRIMARY KEY (ts_code, company_code, ba_code),
  CONSTRAINT fk_trip_sheet_branch_close_sheet FOREIGN KEY (ts_code) REFERENCES trip_sheet (ts_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
