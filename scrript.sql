CREATE DATABASE sistema_acesso
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE sistema_acesso;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(20) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO usuarios (numero, senha) VALUES
('923000001','1234'),
('923000002','abcd'),
('923000003','pass');

SET @numero = '923000001';
SET @senha = '1234';

SELECT 
id,
numero
FROM usuarios
WHERE numero = @numero
AND senha = @senha;

DELIMITER $$

CREATE PROCEDURE login(IN p_numero VARCHAR(20), IN p_senha VARCHAR(255))
BEGIN
IF EXISTS (
SELECT 1 
FROM usuarios 
WHERE numero = p_numero 
AND senha = p_senha
) THEN
SELECT 'LOGIN_OK' AS status;
ELSE
SELECT 'LOGIN_FALHOU' AS status;
END IF;
END $$

CREATE PROCEDURE registrar(IN p_numero VARCHAR(20), IN p_senha VARCHAR(255))
BEGIN
IF EXISTS (
SELECT 1 
FROM usuarios 
WHERE numero = p_numero
) THEN
SELECT 'NUMERO_EXISTE' AS status;
ELSE
INSERT INTO usuarios (numero, senha) VALUES (p_numero, p_senha);
SELECT 'REGISTADO' AS status;
END IF;
END $$

DELIMITER ;

CALL login('923000001','1234');

CALL registrar('923000010','nova_senha');