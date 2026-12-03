use batch76;

select * from emp;

select *, row_number() over() as rownumber from emp;

-- Wrong Syntax
-- select row_number() over() as rownumber, * from emp;

-- Correct Query
select row_number() over() as rownumber, empno,ename,deptno,sal from emp;

select row_number() over(order by sal desc) as rownumber, empno,ename,deptno,sal from emp;

select *, row_number() over(order by sal desc) as rownumber from emp order by sal asc;

-- Rank function
select empno,sal, rank() over(order by sal desc) as ranking from emp ;

-- DenseRank Function
select empno,sal, dense_rank() over(order by sal desc) as ranking from emp ;