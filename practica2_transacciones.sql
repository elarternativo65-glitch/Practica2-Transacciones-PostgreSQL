CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE cuenta (
    id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES usuarios(id),
    monto NUMERIC(10,2) CHECK (monto >= 0)
);

INSERT INTO usuarios (nombre, apellido, email)
VALUES
('Juan', 'Perez', 'juan@gmail.com'),
('Maria', 'Lopez', 'maria@gmail.com');

INSERT INTO cuenta (usuario_id, monto)
VALUES
(3, 1000),
(4, 500);

BEGIN;

UPDATE cuenta
SET monto = monto - 200
WHERE usuario_id = 3;

UPDATE cuenta
SET monto = monto + 200
WHERE usuario_id = 4;

COMMIT;

SELECT * FROM usuarios;
SELECT * FROM cuenta;
