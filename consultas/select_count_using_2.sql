select count(*) from employees
inner join titles on employees.emp_no = titles.emp_no
inner join salaries on salaries.emp_no= employees.emp_no;