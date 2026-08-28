-- Date:-28-08-2026
use batch76;

select curdate(); -- >Returns the Present date 
select now(); -- > Returns the Present Date and Time 
select date(hiredate)from emp; -- > Returns the hiredate of the emp table
select date(now()); -- > Returns Today date
select time(hiredate)from emp;-- > Returns the hiredate time of the emp tabe
select time(now()); -- > Shows the Present time 
select year(hiredate) from emp; -- > Returns the years from the hiredate column of emp table
select hiredate,year(hiredate) from emp; -- >Returns the Hiredates from emp table and returns the year of hiredates from the emp table
select hiredate,year(hiredate)as onlyYear from emp; -- > Returns the Hiredates from emp table and stores the years result as name as onlyYear from the emp table
select hiredate,month(hiredate) from emp; -- > Returns the hiredate from emp table and the Month of the hiredate from the emp table
select hiredate,day(hiredate) from emp; -- > Returns the hiredate from emp table and the Day of the hiredate from the emp table
select hiredate,year(hiredate),month(hiredate),day(hiredate)from emp; -- > Returns the hiredate from emp table, Year from the hiredate table, Month from the hiredate table, Day from the hiredate table from emp
select hour(now()); -- >Returns the Present hour from the present time
select minute(now()); -- > Returns the Present Minute from the present Time
select second(now()); -- > Returns the Present Seconds from the present Time
select hiredate,date_add(hiredate,interval 4 day)from emp; -- > Returns the Hiredate from the emp table and Date_add function is used to Add the dates from the given dates..In this case we take hiredate from emp table and Add the 4 days from the given hiredate from the emp table
select hiredate,date_sub(hiredate,interval 4 day)from emp; -- > Returns the Hiredate from the emp table and Date_sub function is used to Subtract the dates from the given dates..In this case we take hiredate from emp table and Subtract the 4 days from the given hiredate from the emp table
select date_format(hiredate,'%Y')from emp; -- > Returns the hiredate Year as '%Y' and the yeat can be displayed by like this "1980,1981" and so on from the emp table 
select date_format(hiredate,'%M')from emp; -- > Returns the hiredate Month as '%M' and the Month can be displayed by like this "December,Feburvary" and so on from the emp table 
select date_format(hiredate,'%W')from emp; -- > Returns the hiredate Week as '%W' and the Week can be displayed by like this "Wednesday,Friday" and so on from the emp table 
select date_format(hiredate,'%D')from emp; -- > Returns the hiredate Date as '%D' and the Date can be displayed by like this "17th,20th" and so on from the emp table 
select date_format(hiredate,'%Y-%M-%W-%D')from emp; -- >Returns the hiredate and '%Y' Returns the Year and '%M' Returns the Month and '%W' Returns the Week and '%D' Returns the Day and the output displays like "1980-December-Wednesday-!7th,1981-February-Friday-20th" and so on from the emp table
select date_format(hiredate,'%y-%m-%w-%d')from emp; -- > Returns the date_format as number format like this "80-12-3-17,81-02-5-20" and so on from the emp table
select empno,hiredate,datediff(curdate(),hiredate)as daysOfExp from emp; -- > datediff() is used to calculates the number of days between two dates. it means Today's date − employee's hire date = number of days.
-- Look at your first result 
-- empno    hiredate      yearsOfExp
-- 7369     1980-12-17    16690

-- 16690 means:
-- Smith has been employed for 16,690 days.
-- It does not mean 16,690 years. 😄

select empno,hiredate,timestampdiff(year,curdate(),hiredate)as daysOfExp from emp; -- >TIMESTAMPDIFF(YEAR, ...) calculates the number of completed years between those dates.
-- >So the result will be :
-- empno    hiredate      yearsOfExp
-- 7369     1980-12-17     -45

select empno,hiredate,datediff(curdate(),hiredate)/365 as yearsOfExp from emp; -- > DATEDIFF() gives the difference in days. For example, if:
-- DATEDIFF(CURDATE(), hiredate) = 16700 days
-- then:
-- 16700 / 365 = 45.7534 years

-- So:
-- 45.7534
-- means approximately 45.75 years.