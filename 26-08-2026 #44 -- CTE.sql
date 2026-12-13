use batch76;

select * from emp;

select sum(sal) from emp;

select *, sum(sal) over() as result from emp;

select *, sum(sal) over(order by job) as result from emp;

select *, sum(sal) over(partition by job order by job) as result from emp;

select *,
sum(sal) over(partition by job order by job) as result1,
avg(sal) over(partition by job order by job) as result2 
 from emp;
 
 
-- CTE (Common Table Expression)

-- syntax:-
 with cte_name as(
	select query
)

-- Execution
select * from cte_name;

-- Query-1 ( Single Query )
with result as(
	select empno, ename, sal from emp
)

select * from result;

-- Query-2 (With Multiple Queries)
with result1 as(
	select empno,ename,sal, deptno from emp
),
result2 as(
	select deptno,dname,loc from dept
)

select * from result1 as r1 inner join result2 as r2 on r1.deptno=r2.deptno;

-- With Joins

-- select c.custid,c.custname, p.proid, p.pname,p.description
-- from customer as c inner join order as o
-- on c.custid=o.custid
-- inner join orderitem as oi
-- on o.orderid=oi.orderid
-- inner join products as p
-- on p.prodid=oi.prodid

-- With CTE

with customer_result as(
	select custid,cname,mail,mobile from customer
),
order_result as(
	select orderid,orderdate from order
),
 orderitem_result as(
	select custid,cname,mail,mobile from customer
),
product_result as(
	select proid,pname,description from orderitem
)

select * from customer_result as cr inner join order_result as or on r1.deptno=r2.deptno;

-- Advantage of Joins , Views, CTE's is:
-- CTE
with result1 as(
	select col,col,col from table1
),
result2 as(
	select col,col,col from table2
),
result3 as(
	select col,col from result1 inner join result1
    where condition
)
select col,col from result2 inner join result3 on

-- CTS is famous for readability & understandability based on joins and views