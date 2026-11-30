use batch76;

-- Granting Priviliges
create user 'abcd'@'localhost'identified by 'abcd';

grant select,insert on batch76.student to 'abcd'@'localhost';

show grants;

-- Revoking Primiliges

revoke insert on batch76.student from 'abcd'@'localhost'

-- Another User (abcd) route

use batch76;

select * from student;

insert into student values(8,'ccdd',100);

update student set stname='mnop' where stno=8;

delete from student;

drop table student;

show grants;