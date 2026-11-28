-- Lấy toàn bộ lịch sử chơi của WordZilla, xếp lượt chơi mới nhất lên đầu
SELECT * FROM `wordzilla_db`.`wz_game_sessions` ORDER BY `id` DESC;