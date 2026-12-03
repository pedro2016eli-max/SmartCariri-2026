-- T01: Sensores duplicados
DO $$
BEGIN
    INSERT INTO sensor VALUES
    ('TR001', 'Transito', 'Centro');

    RAISE EXCEPTION 'T01: Falhou';
EXCEPTION
    WHEN unique_violation THEN
        RAISE NOTICE 'T01: Aprovado';
END $$;

-- T02: Quantidade negativa de veiculos
DO $$
BEGIN
    INSERT INTO transito (id_sensor, veiculos)
    VALUES ('TR001', -10);

    RAISE EXCEPTION 'T02: Falhou';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'T02: Aprovado';
END $$;

-- T03: Sensor inexistente
DO $$
BEGIN
    INSERT INTO transito (id_sensor, veiculos)
    VALUES ('XX999', 50);

    RAISE EXCEPTION 'T03: Falhou';
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'T03: Aprovado';
END $$;

-- T04: Status invalido
DO $$
BEGIN
    INSERT INTO iluminacao
    (id_sensor, status, consumo_w)
    VALUES ('IL001', 'Invalido', 100);

    RAISE EXCEPTION 'T04: Falhou';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'T04: Aprovado';
END $$;

-- T05: Consumo negativo
DO $$
BEGIN
    INSERT INTO iluminacao
    (id_sensor, status, consumo_w)
    VALUES ('IL001', 'Ligado', -50);

    RAISE EXCEPTION 'T05: Falhou';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'T05: Aprovado';
END $$;

-- T06: Umidade invalida
DO $$
BEGIN
    INSERT INTO ambiental
    (id_sensor, temperatura, umidade)
    VALUES ('AM001', 30, 150);

    RAISE EXCEPTION 'T06: Falhou';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'T06: Aprovado';
END $$;
