select fechaES, idTIPOINGGAST, SUMAINGRESOSGASTOS
from entradasalidadinero
where idtipoinggast=34 AND fechaES between '2018-01-01' and '2018-01-31';