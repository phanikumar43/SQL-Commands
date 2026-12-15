use batch76;

-- Sub Query
select empno,sal
from(select empno, sal from emp where sal>1250) as result
where sal between 2000 and 3000;

-- CTE
with result as(
	select empno,sal from emp where sal>1250
)
select empno,sal from result where sal between 2000 and 3000;

select * from emp;

create table emp_high_salaries(
	empno int,
    ename varchar(10) not null,
    sal int
);

insert into emp_high_salaries
with result as(
	select empno,ename,sal from emp where deptno in(10,20)
)
select empno,ename,sal from result where sal>2200;

select * from emp_high_salaries;

with result as(
	select empno,sal from emp where deptno=10
),
result2 as(
	select empno,sal from result where sal between 2000 and 3000
)
update emp as e inner join result2 as r
on e.empno=r.empno
set e.sal=3500;

with result as(
	select empno,sal from emp where deptno in (10,20)
)
delete e from emp as e inner join result as r
on e.empno=r.empno where r.sal>2000;

select * from emp;