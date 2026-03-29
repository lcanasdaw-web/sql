create or replace view personasview as
select nombre, correo, telefono from personas;


select * from personasview;

update personasview
set nombre = concat(nombre, '-');

create or replace view personasview as
select nombre, correo, telefono from personas;

select * from personasview;

update personasview
set nombre = concat(nombre, '++');

select substr(nombre,1,length(nombre)-3), nombre from personas;

