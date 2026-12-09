use batch76;

select *, lead(sal,1) over() as result from emp;

select *, lead(sal,3) over() as result from emp;

select *, lead(job,1) over() as result from emp;

select *, lag(sal,1) over() as result from emp;

select *, lag(sal,3) over() as result from emp;

select *, first_value(sal) over() as result from emp;

select *, first_value(sal) over(order by job desc) as result from emp;

select *, first_value(sal) over(partition by deptno order by job desc) as result from emp;

select *, first_value(sal) over(partition by deptno order by sal desc) as result from emp;

select *, last_value(sal) over() as result from emp;

select *, last_value(sal) over( order by sal desc) as result from emp;

select *,
last_value(sal) over( order by sal desc
rows between unbounded preceding and unbounded following) as result 
from emp;

select *,
last_value(sal) over(partition by deptno order by sal desc
rows between unbounded preceding and unbounded following) as result 
from emp;