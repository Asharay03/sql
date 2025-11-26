create database trip;
use trip;
create table travel(Sources varchar(20),Destination varchar(20),Distance int);
insert into travel(Sources,Destination,Distance)
Values ("Mumbai","Delhi",500),("Delhi","Mumbai",500),("Pune","Indore",600),("Indore","Pune",600),("Banglore","Chennai",700),("Chennai","Banglore",700);
select * from travel;
insert into travel(Sources,Destination,Distance)
Values ("Mumbai","Pune",600);
insert into travel(Sources,Destination,Distance)
Values ("Pune","Mumbai",600);
with cte as (
select *,row_number() over() as sno
from travel
)
select t1.*
from cte as t1
join cte as t2 
on t1.sources=t2.destination
and t1.destination=t2.sources
and t1.SNo<t2.SNO
;
