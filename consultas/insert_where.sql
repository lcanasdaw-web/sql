insert into tmppersonas
select * from personas
where correo like '%hotmail%';