use batch76;

select *, row_number() over(order by sal desc)as rownumber from emp;

select *, row_number() over(partition by deptno order by sal desc)as rownumber from emp;

select *, rank() over( order by sal desc)as rownumber from emp;

select *, rank() over(partition by deptno order by sal desc)as rownumber from emp;

select *, rank() over(partition by job order by sal desc)as rownumber from emp;

select *, dense_rank() over(partition by job order by sal desc)as rownumber from emp;

select *, ntile(3) over() as result from emp;

select *, ntile(4) over() as result from emp;

select *, ntile(5) over() as result from emp;

select *, ntile(6) over() as result from emp;

select *, ntile(7) over() as result from emp;

select *, ntile(8) over() as result from emp;

select *, ntile(14) over() as result from emp;

select *, ntile(15) over() as result from emp;

select *, ntile(3) over(order by sal desc) as result from emp;

select *, ntile(3) over(partition by deptno order by sal desc) as result from emp;

-- Wrong Syntac
-- select *, ntile(3) over(group by deptno order by sal desc) as result from emp;