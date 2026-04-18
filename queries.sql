SELECT * FROM employees;

SELECT e.*,
row_number() over()as rn
from employees e;

SELECT e.*,
row_number() over(partition by dept_name) as rn
from employees e;

SELECT e.*,
row_number() over(partition by dept_name order by emp_id) as rn
from employees e;


select* from(
  SELECT e.*,
  row_number() over(partition by dept_name order by emp_id) as rn
  from employees e) X
where X.rn < 3;

SELECT e.*,
rank() over()as rnk
from employees e;


SELECT e.*,
rank() over(partition by dept_name order by salary desc) as rnk
from employees e;

select* from(
  SELECT e.*,
  rank() over(partition by dept_name order by emp_id) as rnk
  from employees e) X
where X.rnk < 3;

SELECT e.*,
rank() over(partition by dept_name order by salary desc) as rnk,
dense_rank() over(partition by dept_name order by salary desc) as dense_rnk
from employees e;

SELECT e.*,
lag(salary) over(partition by dept_name order by emp_id) as pre_emp_salary
from employees e;


SELECT e.*,
lag(salary) over(partition by dept_name ) as prev_salary
from employees e;

SELECT e.*,
lag(salary) over(partition by dept_name order by emp_id) as prev_emp_salary,
lead(salary) over(partition by dept_name order by emp_id) as next_emp_salary
from employees e;

SELECT e.*,
lag(salary) over(partition by dept_name order by emp_id) as pre_emp_salary,
case when e.salary < lag(salary)  over(partition by dept_name order by emp_id) then 'higher than previous salary'
     when e.salary > lag(salary)  over(partition by dept_name order by emp_id) then 'lower than previous salary'
     when e.salary = lag(salary)  over(partition by dept_name order by emp_id) then 'same as than previous salary'
     end sal_range
from employees e;

SELECT e.*,
ntile(3) over(order by salary desc) as salary_group
from employees e;

SELECT e.*,
ntile(4) over(partition by dept_name order by emp_id desc) as salary_group
from employees e;
