-- Заполнение рангов стиля
INSERT INTO STYLE_RANK (rank_id, rank_letter, multiplier, requirement) VALUES
(1, 'D', 1.0, 'Базовый уровень стиля'),
(2, 'C', 1.1, 'Начало комбо'),
(3, 'B', 1.3, 'Хорошее комбо'),
(4, 'A', 1.5, 'Отличное комбо'),
(5, 'S', 1.8, 'Превосходно'),
(6, 'SS', 2.0, 'Невероятно'),
(7, 'SSS', 2.5, 'Ультра-стиль'),
(8, 'U', 3.0, 'Unbelievable! (Требует идеальной игры)'),
(9, 'P', 0.0, 'Perfect (Только для P-Rank уровней)');

-- Заполнение игроков
INSERT INTO PLAYER (player_id, name, max_health, total_coins, current_rank_id) VALUES
(1, 'V1', 100, 15400, 8), – Ранг U
(2, 'V2', 100, 8500, 6),  – Ранг SS
(3, 'Gabriel', 200, 0, 1); – Ранг D (он же босс, но пусть будет)

-- Заполнение оружия
INSERT INTO WEAPON (weapon_id, name, base_damage, ammo_type, mastery_level) VALUES
(1, 'Revolver', 40, 'Coins / Punch', 5),
(2, 'Nailgun', 15, 'Nails', 4),
(3, 'Shotgun', 80, 'Shells', 3),
(4, 'Railgun', 100, 'Railgun Magnet', 2),
(5, 'Rocket Launcher', 120, 'Rockets', 4);

-- Заполнение врагов
INSERT INTO ENEMY (enemy_id, name, enemy_class, health, is_prime) VALUES
(1, 'Filth', 'Flesh', 40, FALSE),
(2, 'Stray', 'Flesh', 60, FALSE),
(3, 'Schism', 'Flesh', 80, FALSE),
(4, 'Mindflayer', 'Flesh', 300, FALSE),
(5, 'V2', 'Machine', 500, FALSE),
(6, 'Minos Prime', 'Corpse', 1000, TRUE),
(7, 'Sisyphus Prime', 'Corpse', 1200, TRUE);

-- Заполнение уровней
INSERT INTO LEVEL (level_id, level_code, name, layer_of_hell, par_time_sec) VALUES
(1, '1-1', 'Into the Fire', 'Limbo', 180),
(2, '1-2', 'Wait of the World', 'Limbo', 240),
(3, '1-4', 'Clair de Lune', 'Limbo', 300),
(4, '2-1', 'Bridgeburner', 'Lust', 210),
(5, 'P-1', 'SOUL SURVIVOR', 'Limbo', 120);

-- Заполнение коллектаблов
INSERT INTO COLLECTIBLE (collectible_id, name, type, effect) VALUES
(1, 'Blue Skull', 'Skull', 'Открывает секретные комнаты'),
(2, 'Green Skull', 'Skull', 'Увеличивает здоровье'),
(3, 'ULTRAKILL OST', 'Music', 'Воспроизводит трек'),
(4, 'P-Rank Token', 'Token', 'Получение P-Rank на уровне');

-- --- ЗАПОЛНЕНИЕ СВЯЗЕЙ ---

-- Игрок V1 использует оружие
INSERT INTO PLAYER_WEAPON (player_id, weapon_id, mastery_rank, kills_with_weapon) VALUES
(1, 1, 'Rank 5 (Coin Expert)', 1450),
(1, 2, 'Rank 4 (Nailgunner)', 800),
(1, 3, 'Rank 3 (Pump Action)', 300),
(2, 1, 'Rank 2 (Marksman)', 150),
(2, 5, 'Rank 4 (Demolitionist)', 400);

-- Игроки уничтожали врагов
INSERT INTO PLAYER_ENEMY (player_id, enemy_id, total_kills) VALUES
(1, 1, 500),  – V1 убил 500 Filth
(1, 2, 300),  – V1 убил 300 Stray
(1, 6, 15),   – V1 убил 15 Minos Prime
(1, 7, 5),    – V1 убил 5 Sisyphus Prime
(2, 1, 120),  – V2 убил 120 Filth
(2, 5, 2);    – V2 убил 2 V2 (зеркальный бой)

-- Враги на уровнях
INSERT INTO LEVEL_ENEMY (level_id, enemy_id, max_spawn_count) VALUES
(1, 1, 20), – На 1-1 спавнится много Filth
(1, 2, 5),  – На 1-1 немного Stray
(2, 2, 15),
(2, 3, 8),
(3, 4, 2),  – На 1-4 спавняется Mindflayer
(4, 5, 1);  – На 2-1 спавняется V2

-- Коллектаблы на уровнях
INSERT INTO LEVEL_COLLECTIBLE (level_id, collectible_id, is_secret, location_hint) VALUES
(1, 1, FALSE, 'В конце уровня за баррикадой'),
(1, 2, TRUE, 'Секретная комната в начале уровня'),
(2, 1, FALSE, 'На платформе после первой битвы'),
(3, 3, TRUE, 'За разрушаемой стеной в зоне с лунным светом'),
(5, 4, FALSE, 'Выдается автоматически за прохождение без урона');