CREATE TABLE users (
    id INT PRIMARY KEY,
    anon_user_code VARCHAR(30) NOT NULL,
    role_name VARCHAR(20) NOT NULL    
);

CREATE TABLE waste_rules (
    id INT PRIMARY KEY,
    material VARCHAR(80) NOT NULL,
    bin_color VARCHAR(30) NOT NULL,
    is_public BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE audit_logs (
    id INT PRIMARY KEY,
    user_id INT NOT NULL,
    role_used VARCHAR(20) NOT NULL,
    question VARCHAR(255) NOT NULL,
    ai_response VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users VALUES
(1, 'USR_ANON_001', 'USER'),
(2, 'USR_ANON_002', 'USER'),
(3, 'SRV_AI_BOT', 'AI_SERVICE'),
(4, 'ADM_SYS', 'ADMIN');

INSERT INTO waste_rules VALUES
(1, 'Garrafa PET', 'Vermelha (Plastico)', TRUE),
(2, 'Papelao', 'Azul (Papel)', TRUE),
(3, 'Lata de Aluminio', 'Amarela (Metal)', TRUE);

INSERT INTO audit_logs (id, user_id, role_used, question, ai_response) VALUES
(1, 1, 'USER', 'Onde joga garrafa PET?', 'Lixeira vermelha (plastico).'),
(2, 1, 'USER', 'Onde jogar papelao?', 'Lixeira azul (papel).'),
(3, 2, 'USER', 'Onde jogar lata?', 'Lixeira amarela (metal).');

CREATE VIEW v_audit_mascarado AS
SELECT 
    a.id,
    CONCAT('****', RIGHT(u.anon_user_code, 4)) AS masked_user,
    a.question,
    a.ai_response,
    a.created_at
FROM audit_logs a
JOIN users u ON u.id = a.user_id;


CREATE ROLE app_user;
CREATE ROLE app_ai_service;


GRANT SELECT ON waste_rules TO app_user, app_ai_service; 
GRANT INSERT, SELECT ON audit_logs TO app_user;         
GRANT INSERT ON audit_logs TO app_ai_service;           

REVOKE ALL ON users FROM app_user, app_ai_service;
REVOKE DELETE, UPDATE ON audit_logs FROM app_user, app_ai_service;


CREATE INDEX idx_audit_user_created ON audit_logs (user_id, created_at DESC);


SELECT 
    u.anon_user_code AS quem_consultou,
    a.role_used AS perfil,
    a.question AS o_que_consultou,
    a.ai_response AS resposta_ia,
    a.created_at AS horario
FROM audit_logs a
JOIN users u ON u.id = a.user_id
ORDER BY a.created_at DESC;