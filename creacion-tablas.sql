CREATE TABLE usuarios(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(200) UNIQUE
);

CREATE TABLE cuenta(
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER NOT NULL,
    monto DECIMAL(10,2) CHECK (monto >= 0),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);


INSERT INTO usuarios (nombre, apellido, email)
VALUES
('Juan', 'Perez', 'juan@gmail.com'),
('Maria', 'Lopez', 'maria@gmail.com');

INSERT INTO cuenta (usuario_id, monto)
VALUES
(1, 1000.00),
(2, 500.00);

SELECT * FROM cuenta;