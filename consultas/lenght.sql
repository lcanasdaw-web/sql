update personas
set personas.nombre = (select tmppersonas.nombre from tmppersonas where personas.id = tmppersonas.id)
where personas.id = (select tmppersonas.id from tmppersonas where personas.id = tmppersonas.id);

select * from tmppersonas
where length(nombre)>=15;


delete from tmppersonas
where length(nombre)>=15;