-- Cadastro dos sensores urbanos

INSERT INTO sensor (id_sensor, tipo, localizacao)
VALUES
    ('TR001', 'Transito', 'Centro'),
    ('IL001', 'Iluminacao', 'Lagoa Seca'),
    ('AM001', 'Ambiental', 'Triangulo');


-- Registros de transito

INSERT INTO transito (id_sensor, veiculos)
VALUES
    ('TR001', 114),
    ('TR001', 132),
    ('TR001', 55),
    ('TR001', 97),
    ('TR001', 121);


-- Registros de iluminacao publica

INSERT INTO iluminacao (id_sensor, status, consumo_w)
VALUES
    ('IL001', 'Ligado', 81),
    ('IL001', 'Falha', 0),
    ('IL001', 'Ligado', 119),
    ('IL001', 'Ligado', 125),
    ('IL001', 'Desligado', 0);


-- Registros de monitoramento ambiental

INSERT INTO ambiental (id_sensor, temperatura, umidade)
VALUES
    ('AM001', 24.87, 58),
    ('AM001', 26.45, 74),
    ('AM001', 31.43, 61),
    ('AM001', 37.87, 72),
    ('AM001', 28.77, 74);
