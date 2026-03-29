select *from personas
left join dbemployees.employees on dbemployees.employees.emp_no= personas.id;