select * from entradasalidadinero
inner join personas on personas.id=entradasalidadinero.idPersonaQueRegistro;

select nombre,count(*)
from entradasalidadinero
inner join personas on personas.id=entradasalidadinero.idPersonaQueRegistro
group by 1
having count(*)>8;

select nombre,count(*), sum(sumaIngresosGastos)
from entradasalidadinero
inner join personas on personas.id=entradasalidadinero.idPersonaQueRegistro
group by 1
having count(*)>8;

create view movimientosporpersonas as
select nombre,count(*), sum(sumaIngresosGastos)
from entradasalidadinero
inner join personas on personas.id=entradasalidadinero.idPersonaQueRegistro
group by 1
having count(*)>8;

drop view personasview;

