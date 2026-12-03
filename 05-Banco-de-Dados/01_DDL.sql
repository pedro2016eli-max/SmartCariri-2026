CREATE TABLE sensor (
    id_sensor VARCHAR(10) PRIMARY KEY,
    tipo VARCHAR(30) NOT NULL,
    localizacao VARCHAR(100) NOT NULL,
    CHECK (tipo IN ('Transito', 'Iluminacao', 'Ambiental'))
);

CREATE TABLE transito (
    id_registro SERIAL PRIMARY KEY,
    id_sensor VARCHAR(10) NOT NULL,
    data_hora TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    veiculos INTEGER NOT NULL CHECK (veiculos >= 0),
    FOREIGN KEY (id_sensor) REFERENCES sensor(id_sensor)
);

CREATE TABLE iluminacao (
    id_registro SERIAL PRIMARY KEY,
    id_sensor VARCHAR(10) NOT NULL,
    data_hora TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL,
    consumo_w NUMERIC(8,2) NOT NULL,
    CHECK (status IN ('Ligado', 'Desligado', 'Falha')),
    CHECK (consumo_w >= 0),
    FOREIGN KEY (id_sensor) REFERENCES sensor(id_sensor)
);

CREATE TABLE ambiental (
    id_registro SERIAL PRIMARY KEY,
    id_sensor VARCHAR(10) NOT NULL,
    data_hora TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    temperatura NUMERIC(5,2) NOT NULL,
    umidade INTEGER NOT NULL CHECK (umidade BETWEEN 0 AND 100),
    FOREIGN KEY (id_sensor) REFERENCES sensor(id_sensor)
);

CREATE INDEX idx_transito_data
ON transito(data_hora);

CREATE INDEX idx_iluminacao_data
ON iluminacao(data_hora);

CREATE INDEX idx_ambiental_data
ON ambiental(data_hora);
