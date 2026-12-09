-- Upgrade an existing invutility database for the Vehicle field on Trip Sheet.
-- Run once on the server's database before deploying this version.
-- A new database gets this column from invutility-create.sql.
-- Optional: sheets saved before this have no vehicle.
ALTER TABLE trip_sheet
  ADD COLUMN vehicle_code INT DEFAULT NULL AFTER driver_code,
  ADD KEY idx_trip_sheet_vehicle (vehicle_code);
