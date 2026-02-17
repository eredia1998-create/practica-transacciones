secio,1

BEGIN;

UPDATE cuenta
SET monto = monto - 100
WHERE usuario_id = 1;

commit;

secion,2

BEGIN;

UPDATE cuenta
SET monto = monto - 50
WHERE usuario_id = 1;

commit;