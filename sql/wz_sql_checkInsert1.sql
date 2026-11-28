-- Chèn thử 1 bản ghi mẫu kiểm tra tiếng Việt và kiểu dữ liệu
INSERT INTO `wz_game_sessions` (`player_name`, `difficulty`, `score`, `words_solved`, `play_status`)
VALUES ('Nguyễn Văn Test', 'medium', 480, 12, 'gameover');

-- Đọc lại dữ liệu vừa chèn
SELECT * FROM `wz_game_sessions` ORDER BY `id` DESC;