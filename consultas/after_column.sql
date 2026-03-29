select * from usuarios
where idPersona in(select id from personas where id<=3); 

alter table tmppersonas
add column Camp_Alumno varchar(25) null after correo;