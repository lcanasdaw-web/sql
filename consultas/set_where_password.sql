SELECT * FROM usuarios;
update usuarios
set password='nuevopassword'
where idPersona in(select id from personas
						where correo like '%hotmail%');