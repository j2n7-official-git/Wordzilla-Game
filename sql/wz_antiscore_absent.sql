-- ============================================================================
-- @doclogger Cho phép cột `score` nhận giá trị NULL khi người chơi bỏ cuộc
--            giữa chừng (play_status = 'abandoned'), giữ DEFAULT 0 cho gameover.
-- ============================================================================
ALTER TABLE `wordzilla_db`.`wz_game_sessions`
  MODIFY COLUMN `score` INT UNSIGNED NULL DEFAULT 0;