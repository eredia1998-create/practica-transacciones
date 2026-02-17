BEGIN;

UPDATE cuenta
SET monto = monto - 5000
WHERE usuario_id = 1;

COMMIT;


SELECT * FROM cuenta;

rollback;
