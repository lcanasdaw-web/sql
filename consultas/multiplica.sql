select fechaES, idTIPOINGGAST, SUMAINGRESOSGASTOS, sumaIngresosGastos*2 as SUMAPOR2 from entradasalidadinero
where idtipoinggast=34 AND fechaES between '2018-01-01' and '2018-01-31' order by SUMAPOR2;