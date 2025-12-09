
-- Create database (idempotent)
CREATE DATABASE IF NOT EXISTS `7009db`;

-- App user for any host in the Docker network
DROP USER IF EXISTS 'wwwclient23'@'%';
CREATE USER 'wwwclient23'@'%' IDENTIFIED BY 'wwwclient23Creds';
GRANT SELECT, INSERT ON `7009db`.* TO 'wwwclient23'@'%';
FLUSH PRIVILEGES;

-- Create schema
USE `7009db`;

DROP TABLE IF EXISTS `suggestion`;
CREATE TABLE `suggestion` (
  `id` INT(6) UNSIGNED NOT NULL AUTO_INCREMENT,
  `fullname` VARCHAR(64) DEFAULT NULL,
  `suggestion` LONGTEXT DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Seed data (explicit columns; let AUTO_INCREMENT fill `id`)
INSERT INTO `suggestion` (`fullname`, `suggestion`) VALUES
('Anonymous', 'Provide free chocolate in the offices'),
('Dr B', 'Free copies of BTTF as xmas bonuses');

