alter table personas
add column idPersonaJefe2 int(11) null after telefono;

-- Actualizar los jefes para cada persona, donde pondremos como jefe

update personas
set idPersonaJefe = 4
where id not in (2,3,6,7,9,10);

-- Actualizar los jefes para cada persona, donde pondremos como persona

update personas
set idPersonaJefe = 1
where id in (2,3,6,7,9,10);