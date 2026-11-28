SELECT `player_name`, `score`, `words_solved`, `play_status`, `created_at`
FROM `wordzilla_db`.`wz_game_sessions`
WHERE `difficulty` = 'easy'
ORDER BY `score` DESC, `created_at` ASC
LIMIT 10;