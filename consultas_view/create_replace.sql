create view personasview as
select nombre, correo from personas;

select * from personasview;

create or replace view personasview as
select nombre, correo, telefono from personas;

create or replace view personasview as
select nombre, correo, telefono from personas
where correo like '%hotmail%'
union
select nombre, correo, telefono from personas
where correo like '%yahoo%';
