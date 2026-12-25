-- удаление таблиц, если они уже существуют (для чистого запуска)
DROP TABLE IF EXISTS LEVEL_COLLECTIBLE;
DROP TABLE IF EXISTS LEVEL_ENEMY;
DROP TABLE IF EXISTS PLAYER_ENEMY;
DROP TABLE IF EXISTS PLAYER_WEAPON;
DROP TABLE IF EXISTS COLLECTIBLE;
DROP TABLE IF EXISTS LEVEL;
DROP TABLE IF EXISTS ENEMY;
DROP TABLE IF EXISTS WEAPON;
DROP TABLE IF EXISTS PLAYER;
DROP TABLE IF EXISTS STYLE_RANK;

-- 1. таблица рангов стиля (родительская для PLAYER)
CREATE TABLE STYLE_RANK (
    rank_id INT PRIMARY KEY,
    rank_letter VARCHAR(10) NOT NULL,
    multiplier FLOAT NOT NULL,
    requirement VARCHAR(255)
);

-- 2. таблица игроков
CREATE TABLE PLAYER (
    player_id INT PRIMARY KEY AUTO_INCREMENT, – В PostgreSQL используйте SERIAL
    name VARCHAR(100) NOT NULL,
    max_health INT NOT NULL,
    total_coins INT DEFAULT 0,
    current_rank_id INT,
    FOREIGN KEY (current_rank_id) REFERENCES STYLE_RANK(rank_id) ON DELETE SET NULL
);

-- 3. таблица оружия
CREATE TABLE WEAPON (
    weapon_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    base_damage INT NOT NULL,
    ammo_type VARCHAR(50) NOT NULL,
    mastery_level INT DEFAULT 0
);

-- 4. таблица врагов
CREATE TABLE ENEMY (
    enemy_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    enemy_class VARCHAR(50) NOT NULL,
    health INT NOT NULL,
    is_prime BOOLEAN DEFAULT FALSE
);

-- 5. таблица уровней
CREATE TABLE LEVEL (
    level_id INT PRIMARY KEY AUTO_INCREMENT,
    level_code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    layer_of_hell VARCHAR(50) NOT NULL,
    par_time_sec INT
);

-- 6. таблица собираемых предметов (коллектаблов)
CREATE TABLE COLLECTIBLE (
    collectible_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(50) NOT NULL,
    effect VARCHAR(255)
);

-- таблицы (M:N) --

-- 7. какое оружие использует игрок и его мастерство
CREATE TABLE PLAYER_WEAPON (
    player_id INT,
    weapon_id INT,
    mastery_rank VARCHAR(50),
    kills_with_weapon INT DEFAULT 0,
    PRIMARY KEY (player_id, weapon_id),
    FOREIGN KEY (player_id) REFERENCES PLAYER(player_id) ON DELETE CASCADE,
    FOREIGN KEY (weapon_id) REFERENCES WEAPON(weapon_id) ON DELETE CASCADE
);

-- 8.кого и сколько раз убил игрок
CREATE TABLE PLAYER_ENEMY (
    player_id INT,
    enemy_id INT,
    total_kills INT DEFAULT 0,
    PRIMARY KEY (player_id, enemy_id),
    FOREIGN KEY (player_id) REFERENCES PLAYER(player_id) ON DELETE CASCADE,
    FOREIGN KEY (enemy_id) REFERENCES ENEMY(enemy_id) ON DELETE CASCADE
);

-- 9. какие враги спавнятся на уровне
CREATE TABLE LEVEL_ENEMY (
    level_id INT,
    enemy_id INT,
    max_spawn_count INT DEFAULT 1,
    PRIMARY KEY (level_id, enemy_id),
    FOREIGN KEY (level_id) REFERENCES LEVEL(level_id) ON DELETE CASCADE,
    FOREIGN KEY (enemy_id) REFERENCES ENEMY(enemy_id) ON DELETE CASCADE
);

-- 10. какие коллектаблы спрятаны на уровне
CREATE TABLE LEVEL_COLLECTIBLE (
    level_id INT,
    collectible_id INT,
    is_secret BOOLEAN DEFAULT FALSE,
    location_hint VARCHAR(255),
    PRIMARY KEY (level_id, collectible_id),
    FOREIGN KEY (level_id) REFERENCES LEVEL(level_id) ON DELETE CASCADE,
    FOREIGN KEY (collectible_id) REFERENCES COLLECTIBLE(collectible_id) ON DELETE CASCADE
);