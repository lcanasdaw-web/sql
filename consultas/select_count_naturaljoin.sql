select count(*) from departments
inner join dept_emp using (dept_no)
inner join dept_manager using (dept_no);