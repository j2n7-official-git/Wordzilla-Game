-- ============================================================================
-- @file        sql/wordzilla_db.sql
-- @project     WORDZILLA (Web Component - Đồ Án Cơ Sở)
-- @doclogger   - Mục đích: Bản tổng thể khởi tạo CSDL `wordzilla_db` và bảng
--                `wz_game_sessions` hoàn chỉnh (hỗ trợ NULL cho ván bỏ cuộc,
--                cột ảo `played_at` hiển thị chuẩn dd/mm/yyyy hh:mm:ss không .6f).
--              - Tính chất Idempotent: Dùng IF NOT EXISTS nên chạy lại nhiều lần
--                vẫn an toàn, không báo lỗi và không làm mất dữ liệu cũ.
-- ============================================================================

-- [CỤM 1 - KHỞI TẠO CSDL & BỘ MÃ TIẾNG VIỆT]:
-- - utf8mb4_unicode_ci: Lưu đầy đủ tiếng Việt có dấu cho cột player_name.
CREATE DATABASE IF NOT EXISTS `wordzilla_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Chọn wordzilla_db làm CSDL thao tác mặc định
USE `wordzilla_db`;

-- [CỤM 2 - TẠO BẢNG LƯU KẾT QUẢ VÁN CHƠI (wz_game_sessions)]:
-- - id: Khóa chính tự tăng (AUTO_INCREMENT).
-- - player_name: Tên người chơi nhập ở Slide 1 (tối đa 60 ký tự).
-- - difficulty: Cố định 3 mức độ ENUM ('easy', 'medium', 'hard').
-- - score: Cho phép NULL (khi play_status = 'abandoned') hoặc số nguyên >= 0 (khi 'gameover').
-- - words_solved: Tổng số từ vựng gõ đúng trong ván.
-- - play_status: 'gameover' (hết 3 hoa) | 'abandoned' (bấm Thoát giữa ván).
-- - created_at: Mốc thời gian gốc chuẩn giây (không chứa mili-giây .6f).
-- - played_at: Cột ảo (VIRTUAL) tự động định dạng dd/mm/yyyy hh:mm:ss từ created_at.
-- - INDEX idx_diff_score: Chỉ mục kép tối ưu truy vấn Top 10 Bảng Xếp Hạng.
CREATE TABLE IF NOT EXISTS `wz_game_sessions` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `player_name` VARCHAR(60) NOT NULL,
  `difficulty` ENUM('easy', 'medium', 'hard') NOT NULL DEFAULT 'easy',
  `score` INT UNSIGNED NULL DEFAULT 0,
  `words_solved` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `play_status` ENUM('gameover', 'abandoned') NOT NULL DEFAULT 'gameover',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `played_at`    VARCHAR(25) GENERATED ALWAYS AS (
                   DATE_FORMAT(`created_at`, '%d/%m/%Y %H:%i:%s')
                 ) VIRTUAL,
  INDEX `idx_diff_score` (`difficulty`, `score` DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;