select count(*) from employees
inner join titles using (emp_no);