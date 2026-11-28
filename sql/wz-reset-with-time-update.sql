USE `wordzilla_db`;

-- [CỤM 1 - XÓA SẠCH DỮ LIỆU TEST TẠM THỜI & RESET ID VỀ 1]:
-- - TRUNCATE TABLE: Xóa trắng toàn bộ bản ghi nháp và đặt lại bộ đếm AUTO_INCREMENT về 1.
TRUNCATE TABLE `wz_game_sessions`;

-- [CỤM 2 - THÊM CỘT HIỂN THỊ NGÀY GIỜ CHUẨN VN (dd/mm/yyyy hh:mm:ss - KHÔNG CÓ .6f)]:
-- - GENERATED ALWAYS AS (...) VIRTUAL: MySQL tự động format từ `created_at` (kiểu TIMESTAMP chuẩn giây,
--   không có mili-giây .6f) mỗi khi thêm dòng mới, không tốn dung lượng ổ cứng và không cần sửa PHP.
ALTER TABLE `wz_game_sessions`
ADD COLUMN `played_at` VARCHAR(20)
  GENERATED ALWAYS AS (
    CONCAT(
      LPAD(DAY(`created_at`), 2, '0'), '/',
      LPAD(MONTH(`created_at`), 2, '0'), '/',
      YEAR(`created_at`), ' ',
      TIME(`created_at`)
    )
  ) VIRTUAL AFTER `created_at`;