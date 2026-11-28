-- Date:-14-08-2026 
-- Day:-Friday

-- DO not use mod in where clause
select * from emp where mod(empno,2)=1;

select * from emp where mod(empno,2)=0;

-- Using or
select * from emp where deptno=10 or deptno=20 or deptno=30;

-- Using in
select * from emp where deptno in(10,20,30);

-- using union
select * from emp where deptno=10
union
select * from emp where deptno=20
union
select * from emp where deptno=30