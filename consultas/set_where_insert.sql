SELECT * FROM entradasalidadinero;
update entradasalidadinero
set sumaIngresosGastos=sumaIngresoGastos*1.10
where fechaES='2018-01-03';