-- Init schema for Docker Compose exercise
-- Creates DB and table on first run; safe if rerun
CREATE DATABASE IF NOT EXISTS m340db;
USE m340db;

CREATE TABLE IF NOT EXISTS test (
  id INT AUTO_INCREMENT PRIMARY KEY,
  messaggio VARCHAR(255)
);

INSERT INTO test (messaggio) VALUES ('creato da init.sql');
-- Initialize schema and seed data
CREATE TABLE IF NOT EXISTS test (
  id INT AUTO_INCREMENT PRIMARY KEY,
  messaggio VARCHAR(255)
);

INSERT INTO test (messaggio) VALUES ('record iniziale');
