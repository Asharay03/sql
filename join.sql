create database joins;
use joins;
create table table3(rollno int,name varchar(15));
create table table4(rollno int,name varchar(15));
insert into table3(rollno,name) values(1,"ram"),(2,"shyam"),(3,"radha");
insert into table3(rollno,name) values(1,"ram");
insert into table4(rollno,name) values(1,"sita"),(2,"radhe"),(4,"rani");
select table3.roll , table3.name ,table4.name,table4.rollno
from table3
inner join table4 on table3.roll=table4.rollno;
select table1.rollno , table1.name ,table2.name,table2.rollno
from table1
right join table2 on table1.rollno=table2.rollno
union
select table1.rollno , table1.name ,table2.name,table2.rollno
from table1
left join table2 on table1.rollno=table2.rollno;
select * from table3
union all select * from table3;
set sql_safe_updates=0;
drop table table3;
SELECT rollno
from table3
where rollno >all
(select rollno from table4 where rollno<0);

use world;
show tables;
select * from city;
select District,max(Population) as total from city where District="Madhya Pradesh" group by District having total>50000  ;
select District,count(*) as total from city where District="Madhya Pradesh" and population>50000;
select count(*) from city where population <100000; 
insert into city(Id,Name,Countrycode,District,population)values(4080,"Delhi","IND","Delhi",100000000);
delete from city where Countrycode="pak";

