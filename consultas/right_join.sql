select *from personas
right join dbemployees.employees on dbemployees.employees.emp_no= personas.id;