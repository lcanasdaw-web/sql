select count(*) from employees
inner join titles on employees.emp_no = titles.emp_no;