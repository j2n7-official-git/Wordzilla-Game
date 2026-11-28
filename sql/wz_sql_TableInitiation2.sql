-- ============================================================================
-- @file        sql/wz_sql_TableInitiation.sql (Fix trùng múi giờ +07:00)
-- @project     WORDZILLA (Web Component - Đồ Án Cơ Sở)
-- @doclogger   - Mục đích: Định dạng trực tiếp cột created_at (đã set sẵn
--                --default-time-zone='+07:00') sang chuỗi dd/mm/yyyy HH:ii:ss,
--                tránh cộng dồn +7h lần 2 gây nhảy sang ngày hôm sau.
-- ============================================================================
USE `wordzilla_db`;

ALTER TABLE `wz_game_sessions`
  DROP COLUMN `played_at`,
  ADD COLUMN `played_at` VARCHAR(25) GENERATED ALWAYS AS (
    DATE_FORMAT(`created_at`, '%d/%m/%Y %H:%i:%s')
  ) VIRTUAL;